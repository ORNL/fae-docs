Configuration
=============

Every FAE setting can be set with an environment variable or in a config
file: one in the repository, one for you.

Settings
--------

.. _settings-precedence:

Precedence
^^^^^^^^^^

Where a setting is set in more than one place, this order decides, highest
first:

.. list-table::
   :header-rows: 1
   :widths: 5 45 50

   * - #
     - Source
     - Example
   * - 1
     - The setting's ``FAE_*`` environment variable
     - ``export FAE_CONCURRENCY=8``
   * - 2
     - The repository's ``.fae/config.json``
     - ``{"concurrency": 8}``
   * - 3
     - Your user config, ``~/.fae-global/config.json``
     - ``{"concurrency": 8}``
   * - 4
     - ``$VISUAL``, then ``$EDITOR`` (the editor only)
     - ``export EDITOR=nano``
   * - 5
     - The built-in default
     -

There are no command-line options for these settings.

Config files
^^^^^^^^^^^^

``.fae/config.json``
   Settings shared by everyone working on the repository. It is committed with
   the repository. Only the nearest repository's file applies: a
   subrepository does not inherit its parent's.

``~/.fae-global/config.json``
   Your own settings, in your global state directory. It moves with
   ``FAE_GLOBAL_STATE_ROOT``. FAE ignores it, with a warning, if another user
   owns it or can write to it.

FAE only reads these files; create and edit them yourself. A value FAE cannot
use (the wrong type, an unknown key, a key not allowed in that file, or a file
that is not valid JSON) is reported once and ignored, and the next source in
the order applies. A bad setting never stops a command.

A dotted setting name is a nested object in the file:

.. code-block:: json

   {
     "version": 1,
     "editor": "nano",
     "concurrency": 8,
     "status": {"scan_budget": 2.0},
     "find_cache": {"enabled": false},
     "daemon": {"autostart": false}
   }

Available settings
^^^^^^^^^^^^^^^^^^

.. list-table::
   :header-rows: 1
   :widths: 20 25 30 25

   * - Setting
     - Environment variable
     - Default
     - Allowed in
   * - ``editor``
     - ``FAE_REPO_EDITOR``
     - ``$VISUAL``, ``$EDITOR``, then ``vi``
     - user file
   * - ``concurrency``
     - ``FAE_CONCURRENCY``
     - 4 (fewer on small machines); clamped to 1-64
     - repository and user files
   * - ``status.scan_budget``
     - ``FAE_STATUS_SCAN_BUDGET``
     - ``1.0`` seconds; ``fae status --scan`` ignores it
     - repository and user files
   * - ``find_cache.enabled``
     - ``FAE_FIND_CACHE``
     - ``true``
     - repository and user files
   * - ``daemon.autostart``
     - ``FAE_DAEMON_AUTOSTART``
     - ``true``
     - user file

Booleans accept ``true``/``false``, ``1``/``0``, ``yes``/``no`` and
``on``/``off``.

**The editor can only be set in your user file.** ``fae <file> edit`` runs it,
and a repository's committed ``.fae/config.json`` must not choose the program
that runs on the machine of whoever clones it. For the same reason your own
``editor`` setting comes before ``$VISUAL`` and ``$EDITOR``, as git's
``core.editor`` does.

``daemon.autostart`` is user-only because the daemon is per user, and it may
be started before any repository is involved.

Environment-only variables
^^^^^^^^^^^^^^^^^^^^^^^^^^

These locate the config files themselves, so they cannot be set in one:

- ``FAE_GLOBAL_STATE_ROOT``: moves the global state directory, and with it
  the user config file, to ``$FAE_GLOBAL_STATE_ROOT/.fae-global``. The daemon
  and the CLI must use the same value.
- ``FAE_WORK_DIR``: the directory FAE works from, instead of the shell's. It
  also decides which repository's ``.fae/config.json`` applies.

Plugin Configuration
--------------------

Plugins in FAE are installed on a per-repository basis. Each plugin resides in the repository under:

``.fae/plugins/ingest/``

Each plugin must include a JSON configuration file named ``plugin.json`` with the following required attributes:

- name: A string used to identify the plugin.
- version: A string specifying the plugin’s version.
- provides: The top-level metadata keys the plugin writes. FAE records which
  plugin owns which keys from this list.

Optional Attributes:

- description: A brief description of what the plugin does.
- authors: A list of authors who created the plugin.
- license: The license under which the plugin is released.
- file_rules: Rules defining which files trigger the plugin:
  - supported_extensions: List of file extensions that will trigger the plugin.
  - unsupported_extensions: List of file extensions that should be ignored by the plugin.
- dir_rules: The same rules, applied to directories.
- execution: Optional warm-start execution: ``runner`` (``"python-fork-v1"``), ``entrypoint`` (default ``"bin/plugin.py:main"``) and ``preload_modules``.
- custom: Additional configuration options specific to the plugin. Not used directly by FAE.

Location: ``.fae/plugins/ingest/<plugin_name>/plugin.json``

Example plugin.json:

.. code-block:: json

    {
      "name": "fae-nwchem",
      "version": "0.0.0",
      "provides": ["nwchem"],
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
store. This keeps the number of files under ``.fae``, and so the inode count,
growing far more slowly than the number of tracked files; one file per
tracked path would cost four inodes per file.

.. code-block:: text

   .fae/
   ├── .gitignore                      # Written by fae init; excludes everything machine-local or derived
   ├── local.json                      # Sharing policy (machine-local, git-ignored; see Sharing)
   ├── config.json                     # Repository settings (optional, committed; see Settings)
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

.. _versioning-with-git:

Versioning ``.fae`` with git
^^^^^^^^^^^^^^^^^^^^^^^^^^^^

``.fae`` is designed to be committed to git, with or without the data it
describes. ``fae init`` writes ``.fae/.gitignore``, which leaves out
everything that is derived or belongs to one machine:

.. code-block:: text

   fae-cache.*              # find and tab-completion caches
   **/*.lock                # lock files
   *.lock
   watch_token*             # which daemon is watching, per machine
   plugins/ingest/*/venv/   # each plugin's private Python environment
   local.json               # the sharing policy

Everything else is committed: the mapping, both metadata stores, the ingest
registry, ``subrepo.json``, ``config.json`` and each plugin's own files.

**What works straight after a clone.** All the metadata is there: ``get``,
``set`` and ``find`` work at once.

**What to do after cloning:**

1. **Decide who can read it.** The sharing policy is not committed, and git
   creates the clone's files with your umask, so with a common umask such as
   ``022`` the clone's ``.fae`` is readable by everyone on the machine.
   ``fae share status`` reports this as a conflict. Run
   ``fae share set --private`` to keep it to yourself, or
   ``fae share set <group>`` to share it. See :doc:`../user_guide/sharing`.
2. **Reinstall plugins** before ingesting. Their Python environments are not
   committed, so ``ingest`` fails in a fresh clone until each plugin is
   installed again from its original source with ``fae plugin install``.
3. **Rebuild the caches** if you want them: ``fae cache build``.

Global State (``~/.fae-global/``)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Each user has one global state directory, outside any repository. It holds:
the daemon's lock and log, the list of repositories the user has registered,
and the user's own settings file. It is ``~/.fae-global``, or
``$FAE_GLOBAL_STATE_ROOT/.fae-global`` when that variable is set; the daemon
and the CLI must use the same location.

.. code-block:: text

   ~/.fae-global/
   ├── fae_daemon_<host>.lock         # Daemon lock; also records the daemon's pid, version and heartbeat
   ├── logs/
   │   └── fae_daemon_<host>.log      # Daemon log, rotated at 10 MiB, keeping two old copies (.1, .2)
   ├── config.json                    # Your settings (optional; see Settings)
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
