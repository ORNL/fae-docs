Quickstart
==========

This guide walks you through the basic operations of FAE: creating a
repository, attaching metadata to files by hand and with a plugin, and
searching it. It assumes FAE is installed (see :doc:`installation`).

Set Up FAE
----------

Run ``fae setup`` once after installing:

.. code-block:: console

   $ fae setup
   Daemon started (v3.6.2).

This creates your global configuration in ``~/.fae-global`` and adds tab
completion to your shell. It also starts FAE's optional background daemon,
which is not needed for anything in this guide. See :ref:`installation-setup`
for exactly what setup changes, and :doc:`daemon` for what the daemon adds.

Initialize a Repository
-----------------------

FAE stores metadata in a ``.fae`` directory at the top of the directory tree
it describes. Create one in your project directory:

.. code-block:: console

   $ cd /path/to/project
   $ fae init

``fae init`` prints nothing when it succeeds. Every file under
``/path/to/project`` can now carry metadata.

The examples below use two NWChem input files in this directory,
``water.nw`` and ``methane.nw``.

Setting Metadata
----------------

Assign metadata to a file with ``set``. Each command names one key and its
value:

.. code-block:: console

   $ fae water.nw set 'author="Jane Doe"'
   $ fae water.nw set 'conditions.temperature=300'
   $ fae water.nw set 'tags=["water", "benchmark"]'

Dots in a key create nested objects, so ``conditions.temperature`` is the key
``temperature`` inside the object ``conditions``.

.. note::

   **Put the whole assignment in single quotes.** FAE reads a value as JSON,
   so ``8`` is a number and ``"8"`` (with double quotes) is a string. But the
   shell removes double quotes before FAE sees them, unless they are inside
   single quotes.

   With single quotes, FAE receives ``run_id="8"`` and stores a string:

   .. code-block:: console

      $ fae water.nw set 'run_id="8"'
      $ fae water.nw get run_id
      "8"

   Without single quotes, FAE receives ``run_id=8`` and stores a number:

   .. code-block:: console

      $ fae water.nw set run_id="8"
      $ fae water.nw get run_id
      8

   Single quotes also keep the shell from treating ``[``, ``]`` and ``*`` as
   filename patterns, as in ``fae water.nw set 'tags[0]="solvent"'``.

Retrieving Metadata
-------------------

Print a file's metadata with ``get``:

.. code-block:: console

   $ fae water.nw get
   {
       "author": "Jane Doe",
       "conditions": {
           "temperature": 300
       },
       "tags": [
           "water",
           "benchmark"
       ]
   }

Name a key to print only that part:

.. code-block:: console

   $ fae water.nw get author
   "Jane Doe"
   $ fae water.nw get conditions.temperature
   300

.. note::

   When there is nothing to print (the file has no metadata, or lacks the
   key) ``get`` prints nothing and exits with status 3. Add ``-v`` to be told
   why:

   .. code-block:: console

      $ fae water.nw get -v missing
      ERROR water.nw: key '.missing' not found

Extracting Metadata with a Plugin
---------------------------------

Plugins extract metadata from files automatically. Plugins are installed per
repository, so install them from inside the repository. Here, the NWChem
plugin is cloned and installed from the local copy:

.. code-block:: console

   $ git clone https://code.ornl.gov/dlsw/fae/ingestion-plugins/nwchem.git ~/nwchem
   $ fae plugin install ~/nwchem
   Installed plugin fae_nwchem   0.0.0

List the installed plugins to check:

.. code-block:: console

   $ fae plugin ls
   Plugins:
    - fae_nwchem : 0.0.0   environment: ok

Then ingest a file. FAE finds the plugin that handles ``.nw`` files, runs it,
and attaches what it extracts:

.. code-block:: console

   $ fae water.nw ingest
   1 file matched for ingestion; 1 parallel ingestion worker; execution mode: warm fork.
   Files and Directories Ingested:
   - /path/to/project/water.nw using fae_nwchem plugin

The plugin's metadata is stored under its own key, ``nwchem``, alongside the
keys you set by hand, which are kept:

.. code-block:: console

   $ fae water.nw get nwchem.method.primary
   "dft"
   $ fae water.nw get author
   "Jane Doe"

To ingest every file under a directory, add ``-r`` before the command:

.. code-block:: console

   $ fae . -r ingest

See :doc:`custom_plugins` to write your own.

Finding Files
-------------

Search metadata with ``find``. It prints the path of every file whose metadata
matches the query:

.. code-block:: console

   $ fae . -r find 'nwchem.method.primary == "scf"'
   methane.nw
   $ fae . -r find 'nwchem.method.primary == "dft" and conditions.temperature > 250'
   water.nw

Quote the whole query in single quotes; unquoted, the shell reads ``>`` and
``<`` as redirection. ``-r`` searches everything under the path, and must come
before ``find``.

Results are not printed in alphabetical order: in a small repository they
come in the order the files were first given metadata. The order is the same
every time you run the same search, but can change as the repository grows.
Pipe the output through ``sort`` if you need it alphabetical.

The output of ``find`` can be passed to ``get`` with ``-`` as the path, which
reads paths from standard input:

.. code-block:: console

   $ fae . -r find 'nwchem.tasks[].operation == "energy"' | fae - get nwchem.title
   [
       {
           "methane.nw": "Methane SCF energy"
       },
       {
           "water.nw": "Water DFT energy"
       }
   ]

Checking the Repository
-----------------------

``fae status`` summarizes the repository: where it is, how it is shared, how
many files are tracked, and the state of the daemon and the search cache.

.. code-block:: console

   $ fae status

   Repository
       /path/to/project

   Sharing
       declared   private
       effective  you only           in sync

   Daemon Service Health (<host>)
       HEALTHY v3.6.2 — watching this repository

   Metadata
       2 tracked, 2 present

   Cache
       absent — run `fae cache build` to create it

If a tracked file is moved or deleted while no daemon is watching, its
metadata is left behind, and ``fae status`` lists it under **Orphaned Metadata
Detected**, with a possible new location when it finds a file with identical
content. See :doc:`status`.
