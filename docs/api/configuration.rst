Configuration
=============

FAE uses two configuration locations: a local repository configuration and
a global user configuration.

CLI Environment Variables
-------------------------

The following environment variables can be used to configure FAE from the command line:

- **`FAE_GLOBAL_STATE_ROOT`**: Specifies the location of the `.fae-global` configuration file. Both the daemon and CLI tool must use this path consistently.
- **`FAE_REPO_EDITOR`**: Defines the preferred editor when running `fae <file> edit`.

Plugin Configuration
--------------------

Plugins in FAE are installed on a per-repository basis. Each plugin resides in the repository under:

``.fae/plugins/ingest/``

Each plugin must include a JSON configuration file named plugins.json with the following required attributes:

- name: A string used to identify the plugin.
- version: A string specifying the plugin’s version.

Optional Attributes:

- description: A brief description of what the plugin does.
- authors: A list of authors who created the plugin.
- license: The license under which the plugin is released.
- file_rules: Rules defining which files trigger the plugin:
  - supported_extensions: List of file extensions that will trigger the plugin.
  - unsupported_extensions: List of file extensions that should be ignored by the plugin.
- custom: Additional configuration options specific to the plugin. Not used directly by FAE.

Location: ``.fae/plugins/<plugin_name>/plugins.json``

Example plugins.json:

.. code-block:: json

    {
      "name": "fae-nwchem",
      "version": "0.0.0",
      "description": "A NWChem metadata ingestion engine",
      "authors": ["Joshua Brown"],
      "license": "MIT",
      "file_rules": {
        "supported_extensions": [".nw"],
        "unsupported_extensions": []
      },
      "custom": {}
    }


Storage Structure
------------------

Local Repository (``.fae/``)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Every store that grows with the number of tracked files is *sharded*: entries
are packed into JSON shard files of roughly 1,024 entries each, and the shard
count doubles as the repository grows. A repository starts with one shard per
store. This keeps the inode count and per-command memory bounded at FAE's
design target of 10 million files per repository; one file per tracked path
would cost four inodes per file.

.. code-block:: text

   .fae/
   ├── .gitignore                      # Written by fae init; excludes everything machine-local or derived
   ├── local.json                      # Sharing policy (machine-local, git-ignored; see Sharing)
   ├── subrepo.json                    # Child repositories recorded in this one (see Nested repositories)
   ├── fae-cache.keys                  # Tab-completion key cache (derived, git-ignored)
   ├── fae-cache.find.sqlite           # Find cache, built by `fae cache build` (derived, git-ignored)
   ├── watch_token.<host>.<uid>        # Identifies the daemon watching this repo (git-ignored)
   ├── mapping/
   │   ├── manifest.json               # Shard count, hash function, split progress
   │   ├── 0000.json                   # {"relative/path": "<uuid>", ...}
   │   └── ...
   ├── metadata/
   │   ├── user/                       # User documents: the only metadata `find` searches
   │   │   ├── manifest.json
   │   │   ├── 00000000.json           # {"<uuid>": {"v": <generation>, "record": <document>}, ...}
   │   │   └── ...
   │   └── fae/                        # FAE records: content hash, inode, mtime, ingest provenance
   │       ├── manifest.json
   │       ├── 00000000.json
   │       └── ...
   ├── ingest/
   │   └── registry.json               # For each plugin@version, the keys it provides
   ├── status/                         # Written by `fae status`: last scan summary, damage markers
   └── plugins/
       └── ingest/
           ├── <plugin_name>/          # One installed plugin
           │   ├── bin/
           │   │   └── plugin.py       # Plugin entry point
           │   ├── venv/               # Plugin's private virtual environment (git-ignored)
           │   ├── plugin.json         # Plugin manifest
           │   └── requirements.txt    # Plugin dependencies
           └── ...

Each shard has a ``.<shard>.lock`` file beside it, used for locking and
ignored by git. Shard and lock files are FAE's internal format: read them
freely, but change metadata only through ``fae`` commands (including
``fae <path> edit``), because a hand edit to a shard bypasses locking and can
affect every entry in it. ``fae mapping get <path>`` shows the UUID a path is
stored under.

Repositories created before sharding (one ``<uuid>.json`` file per tracked
file) are refused by current FAE versions and must be re-created.

Global State (``~/.fae-global/``)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Each user has one global state directory, outside any repository. It holds:
the daemon's lock and log, and the list of repositories
the user has registered. It is ``~/.fae-global``, or
``$FAE_GLOBAL_STATE_ROOT/.fae-global`` when that variable is set; the daemon
and the CLI must use the same location.

.. code-block:: text

   ~/.fae-global/
   ├── fae_daemon_<host>.lock         # Daemon lock; also records the daemon's pid, version and heartbeat
   ├── logs/
   │   └── fae_daemon_<host>.log      # Daemon log, rotated at 10 MiB, keeping two old copies (.1, .2)
   ├── repositories.json              # Repositories this user has registered (fae init)
   └── .repositories.json.lock        # Lock guarding concurrent writes to repositories.json

The lock and log are named by host, so one home directory shared across
several login nodes holds a separate daemon lock and log for each node.

The directory is private to its user:

* FAE creates it with mode ``0700``, whatever the umask.
* FAE refuses to use it if it is owned by another user, or if it is writable
  by the group or by others. A directory that is only readable by others
  (for example ``0755``) is accepted.

Do not point several users at the same ``FAE_GLOBAL_STATE_ROOT``; each user
needs their own.

Metadata File Format
--------------------

Each tracked file has two JSON documents, stored in different shards under
the same UUID.

**The user document** holds exactly what users and ingest plugins set, and
nothing else. It is always a JSON object, and it is the only document ``find``
searches. ``fae <path> get`` prints it:

.. code-block:: console

   $ fae data.csv set 'author="Jane Doe"'
   $ fae data.csv set 'experiment.name="thermal_analysis"'
   $ fae data.csv set 'experiment.temperature=450.0'
   $ fae data.csv set 'tags=["simulation","validated"]'
   $ fae data.csv get
   {
       "author": "Jane Doe",
       "experiment": {
           "name": "thermal_analysis",
           "temperature": 450.0
       },
       "tags": [
           "simulation",
           "validated"
       ]
   }

**The FAE record** is written by FAE itself: the file's identity and the
fingerprint used to recognise it after a move. Users never set it, and
``find`` does not search it. ``fae <path> get --all`` prints it before the
user document:

.. code-block:: console

   $ fae data.csv get --all
   [
       {
           "uuid": "540e67f0-7f0f-4e72-8353-4cc543542c26",
           "hash": "84209a9dbba935659c1a39c5ae51c20cfbfd4383bdd1a655c3e57605304c565d",
           "hash_algo": "file-blake3-content-v1",
           "posix_type": "file",
           "modified": 1790958490884423858,
           "inode": 680725,
           "device": 2096
       },
       {
           "author": "Jane Doe",
           ...
       }
   ]

.. list-table::
   :header-rows: 1
   :widths: 20 80

   * - Field
     - Meaning
   * - ``uuid``
     - FAE's identifier for this path; the mapping links the path to it
   * - ``hash`` / ``hash_algo``
     - Content fingerprint and the algorithm that produced it (BLAKE3 over
       file contents; for directories, over the names of direct children)
   * - ``posix_type``
     - ``file`` or ``directory``
   * - ``modified``
     - File mtime in nanoseconds when the hash was last computed
   * - ``inode`` / ``device``
     - Used to recognise renames on the same filesystem
   * - ``ingest``
     - Present after ingest: the ``plugin@version`` entries that wrote keys
       in the user document (details in ``.fae/ingest/registry.json``)

On disk, each shard entry wraps its document with a generation counter that
FAE uses to detect concurrent writes:

.. code-block:: json

   {
       "540e67f0-7f0f-4e72-8353-4cc543542c26": {
           "v": 4,
           "record": {"author": "Jane Doe", "...": "..."}
       }
   }

Precedence
----------

Configuration values are resolved in this order (later overrides earlier):

1. Built-in defaults
2. Global configuration
3. Repository configuration
4. Default environment variables
4. FAE specific environment variables FAE_<>
5. Command-line options
