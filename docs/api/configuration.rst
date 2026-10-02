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
   │   │   ├── 00000000.json           # {"<uuid>": <document>, ...}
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

Global Configuration (``~/.fae-global/``)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
State that spans repositories lives outside any single ``.fae/`` directory, keyed per host to support multi-login-node clusters:

.. code-block:: text

   ~/.fae-global/
   ├── fae_daemon_<hostname>.lock       # Per-host daemon lock
   ├── daemon.log           # Daemon log file
   ├── repositories.json                # Registry of known repositories on this host
   └── repositories.json.lock           # Lock guarding concurrent writes to repositories.json


Metadata File Format
--------------------

Individual metadata files are JSON, they can be a list or dict:

.. code-block:: json

   {
     "file": "/path/to/data.csv",
     "hash": "sha256:abc123...",
     "metadata": {
       "author": "Jane Doe",
       "date": "2024-01-15",
       "experiment": {
         "name": "thermal_analysis",
         "temperature": 450.0,
         "pressure": 101.325
       },
       "tags": ["simulation", "validated"]
     },
     "created": "2024-01-15T10:30:00Z",
     "modified": "2024-01-16T14:22:00Z"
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
