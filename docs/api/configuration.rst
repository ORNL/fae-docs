Configuration
=============

FAE uses two configuration locations: a local repository configuration and
a global user configuration.

Repository Configuration
------------------------

Location: ``.fae/config.yaml`` in each repository.

.. code-block:: yaml

   # Repository-specific configuration
   repository:
     # Repository name (optional, for display purposes)
     name: my_experiment_data
     
     # Default metadata applied to new files
     defaults:
       project: thermal_analysis
       institution: ORNL
     
     # File patterns to ignore
     ignore:
       - "*.tmp"
       - "*.log"
       - ".git/*"
     
     # Required metadata keys (validation)
     required_keys:
       - author
       - date

Global Configuration
--------------------

Location: ``~/.fae-global/config.yaml``

.. code-block:: yaml

   # Global FAE configuration
   global:
     # Default author for all repositories
     default_author: "Jane Doe <jane.doe@example.com>"
     
     # Enable tab completion key caching
     cache_keys: true
     
     # Maximum cached keys per repository
     max_cached_keys: 1000
     
     # Default output format: text, json, table
     output_format: text
     
     # Color output
     color: true

Service Configuration
---------------------

Location: ``~/.fae-global/service.yaml``

.. code-block:: yaml

   # Background service configuration
   service:
     # Directories to monitor
     watch_paths:
       - /home/user/data
       - /scratch/project
     
     # Event debounce interval (milliseconds)
     debounce_ms: 100
     
     # Log level: debug, info, warning, error
     log_level: info
     
     # Log file location
     log_file: ~/.fae-global/service.log
     
     # PID file location
     pid_file: ~/.fae-global/service.pid
     
     # Preserve metadata for deleted files
     preserve_deleted: true
     preserve_days: 30

Integration Configuration
-------------------------

Location: ``~/.fae-global/integrations.yaml``

.. code-block:: yaml

   # DataFed integration
   datafed:
     endpoint: https://datafed.ornl.gov
     default_collection: c/my_project
     auto_sync:
       enabled: false
       interval_minutes: 30
   
   # Constellation integration
   constellation:
     endpoint: https://constellation.ornl.gov
     default_license: CC-BY-4.0

Plugin Configuration
--------------------

Location: ``~/.fae-global/plugins.yaml``

.. code-block:: yaml

   # Installed plugins
   plugins:
     nwchem:
       path: ~/.fae-global/plugins/nwchem
       enabled: true
       config:
         extract_coordinates: true
         parse_energies: true
     
     hdf5_extractor:
       path: ~/.fae-global/plugins/hdf5_extractor
       enabled: true

Storage Structure
-----------------

Local Repository (``.fae/``)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^

.. code-block:: text

   .
   ├── status
   ├── mapping.json                    # POSIX path mapping to FAE UUIDs
   ├── fae-cache.sqlite                # SQLite cache (non-versioned, fast access)
   ├── .gitignore                      # Make .fae compatible with git by ignoring blobs
   ├── metadata/
   │   ├── user/
   │   │   ├── <uuid1>.json            # User metadata for file 1
   │   │   ├── <uuid2>.json            # User metadata for file 2
   │   │   └── ...
   │   └── fae/
   │       ├── <uuid1>.json            # Internal FAE metadata for file 1
   │       ├── <uuid2>.json            # Internal FAE metadata for file 2
   │       └── ...
   └── plugins/
       └── ingest/
           ├─── <plugin_name>/         # Internal FAE metadata for file 1
           │     ├── bin/
           │     │   └── plugin.py     # Plugin executable
           │     ├── venv/             # Virtual env used to run plugin in separate process
           │     ├── plugin.json       # Plugin configuration file
           │     └── requirements.txt  # Plugin depdencies
           └── ...


Global Directory (``~/.fae-global/``)
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

.. code-block:: text

   ~/.fae-global/
   ├── repositories.json    # Which repositories the daemon is watching
   ├── daemon.log           # Daemon log file
   └── fae_deamon.lock      # Daemon PID file

Metadata File Format
--------------------

Individual metadata files are JSON, they can be list or dicts:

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
2. Global configuration (``~/.fae-global/config.yaml``)
3. Repository configuration (``.fae/config.yaml``)
4. Environment variables
5. Command-line options
