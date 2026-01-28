CLI Reference
=============

Complete command-line interface reference for FAE.

Global Options
--------------

These options are available for all commands:

.. code-block:: text

   -h, --help          Show help message and exit
   -v, --verbose       Increase output verbosity
   -q, --quiet         Suppress non-essential output
   --version           Show version and exit
   --json              Output in JSON format
   -r, --recursive     Apply command recursively

Commands
--------

fae init
^^^^^^^^

Initialize a FAE repository in the current directory.

.. code-block:: bash

   fae init [options]

**Options:**

``--global``
   Also initialize global configuration if not present

**Examples:**

.. code-block:: bash

   cd /path/to/data
   fae init

fae set
^^^^^^^

Set metadata on a file.

.. code-block:: bash

   fae <file> set '<key>=<value>'

**Arguments:**

``<file>``
   Path to the file

``<key>=<value>``
   Metadata assignment expression

**Examples:**

.. code-block:: bash

   fae data.csv set 'author="John Doe"'
   fae data.csv set 'experiment.temperature=300.5'
   fae data.csv set 'tags=["alpha", "beta"]'

fae get
^^^^^^^

Retrieve metadata from a file.

.. code-block:: bash

   fae <file> get [key]

**Arguments:**

``<file>``
   Path to the file

``[key]``
   Optional metadata key to retrieve. If omitted, returns all metadata.

**Examples:**

.. code-block:: bash

   fae data.csv get author
   fae data.csv get experiment.temperature
   fae data.csv get  # Returns all metadata

fae rm
^^^^^^

Remove metadata from a file.

.. code-block:: bash

   fae <file> rm <key>

**Arguments:**

``<file>``
   Path to the file

``<key>``
   Metadata key to remove

**Examples:**

.. code-block:: bash

   fae data.csv rm author
   fae data.csv rm experiment.temperature

fae find
^^^^^^^^

Find files matching metadata criteria.

.. code-block:: bash

   fae <directory> [-r] find '<query>'

**Arguments:**

``<directory>``
   Directory to search

``<query>``
   Metadata query expression

**Query Operators:**

* Comparison: ``==``, ``!=``, ``<``, ``<=``, ``>``, ``>=``
* Logical: ``and``, ``or``, ``not``
* Grouping: ``(`` ``)``

**Examples:**

.. code-block:: bash

   fae . -r find '.author == "John"'
   fae . -r find '.temperature > 300 and .validated == true'
   fae . -r find '(.status == "pass" or .status == "skip") and .priority > 5'

fae list
^^^^^^^^

List files tracked by FAE.

.. code-block:: bash

   fae [directory] [-r] list [options]

**Options:**

``--with-metadata``
   Include metadata summary

``--format {table,json,paths}``
   Output format

**Examples:**

.. code-block:: bash

   fae list
   fae . -r list
   fae . -r list --with-metadata

fae ingest
^^^^^^^^^^

Automatically extract metadata using plugins.

.. code-block:: bash

   fae <file_pattern> [-r] ingest [options]

**Options:**

``--plugin <name>``
   Specify plugin to use

``--dry-run``
   Show what would be extracted without applying

**Examples:**

.. code-block:: bash

   fae *.h5 ingest
   fae . -r ingest --plugin nwchem
   fae data.csv ingest --dry-run

fae export
^^^^^^^^^^

Export metadata in various formats.

.. code-block:: bash

   fae <path> [-r] export [options]

**Options:**

``--format {json,datafed,constellation}``
   Export format

``--output <file>``
   Output file (default: stdout)

**Examples:**

.. code-block:: bash

   fae data.csv export
   fae . -r export --format datafed > metadata.json
   fae . -r export --format constellation --output pub_metadata.json

fae import
^^^^^^^^^^

Import metadata from external sources.

.. code-block:: bash

   fae import [options] <source> <file>

**Options:**

``--format {json,datafed}``
   Import format

**Examples:**

.. code-block:: bash

   fae import metadata.json data.csv
   fae import --format datafed datafed_export.json data.csv

fae plugin
^^^^^^^^^^

Manage FAE plugins.

.. code-block:: bash

   fae plugin <subcommand> [options]

**Subcommands:**

``install <path|url>``
   Install a plugin

``remove <name>``
   Remove a plugin

``list``
   List installed plugins

``info <name>``
   Show plugin details

**Examples:**

.. code-block:: bash

   fae plugin install /path/to/plugin
   fae plugin install https://github.com/user/fae-plugin.git
   fae plugin list
   fae plugin remove myplugin

fae service
^^^^^^^^^^^

Manage the background service.

.. code-block:: bash

   fae service <subcommand> [options]

**Subcommands:**

``start``
   Start the background service

``stop``
   Stop the background service

``restart``
   Restart the service

``status``
   Show service status

**Options (for start):**

``--foreground``
   Run in foreground (for systemd/launchd)

``--verbose``
   Enable verbose logging

**Examples:**

.. code-block:: bash

   fae service start
   fae service status
   fae service stop

fae validate
^^^^^^^^^^^^

Validate metadata against a schema.

.. code-block:: bash

   fae <path> [-r] validate --schema <schema_file>

**Examples:**

.. code-block:: bash

   fae data.csv validate --schema my_schema.json
   fae . -r validate --schema experiment_schema.json

Exit Codes
----------

.. list-table::
   :header-rows: 1
   :widths: 20 80

   * - Code
     - Meaning
   * - 0
     - Success
   * - 1
     - General error
   * - 2
     - Command line usage error
   * - 3
     - File not found
   * - 4
     - Repository not initialized
   * - 5
     - Validation error

Environment Variables
---------------------

``FAE_HOME``
   Override global configuration directory (default: ``~/.fae-global``)

``FAE_LOG_LEVEL``
   Set logging level: ``DEBUG``, ``INFO``, ``WARNING``, ``ERROR``

``FAE_NO_COLOR``
   Disable colored output
