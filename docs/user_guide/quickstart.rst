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

.. include:: ../api/snippets/plugin_ingest/test_19_1.rst

``fae init`` prints nothing when it succeeds. Every file under
``/path/to/project`` can now carry metadata.

The examples below use two NWChem input files in this directory,
``water.nw`` and ``methane.nw``.

Setting Metadata
----------------

Assign metadata to a file with ``set``. Each command names one key and its
value:

.. include:: ../api/snippets/plugin_ingest/test_19_2.rst

Dots in a key create nested objects, so ``conditions.temperature`` is the key
``temperature`` inside the object ``conditions``.

.. note::

   **Put the whole assignment in single quotes.** FAE reads a value as JSON,
   so ``8`` is a number and ``"8"`` (with double quotes) is a string. But the
   shell removes double quotes before FAE sees them, unless they are inside
   single quotes.

   With single quotes, FAE receives ``run_id="8"`` and stores a string:

   .. include:: ../api/snippets/set_get/test_21_10.rst

   Without single quotes, FAE receives ``run_id=8`` and stores a number:

   .. include:: ../api/snippets/set_get/test_21_11.rst

   Single quotes also keep the shell from treating ``[``, ``]`` and ``*`` as
   filename patterns, as in ``fae water.nw set 'tags[0]="solvent"'``.

Retrieving Metadata
-------------------

``get`` with no key, as above, prints a file's whole document. Name a key to
print only that part:

.. include:: ../api/snippets/plugin_ingest/test_19_3.rst

.. note::

   When there is nothing to print (the file has no metadata, or lacks the
   key) ``get`` prints nothing and exits with status 3. Add ``-v`` to be told
   why:

   .. include:: ../api/snippets/plugin_ingest/test_19_4.rst

Extracting Metadata with a Plugin
---------------------------------

Plugins extract metadata from files automatically. Plugins are installed per
repository, so install them from inside the repository. Here, the NWChem
plugin is cloned next to the project directory:

.. code-block:: console

   $ git clone https://code.ornl.gov/dlsw/fae/ingestion-plugins/nwchem.git ../nwchem

and installed from that local copy:

.. include:: ../api/snippets/plugin_ingest/test_19_5.rst

List the installed plugins to check:

.. include:: ../api/snippets/plugin_ingest/test_19_6.rst

Then ingest a file. FAE finds the plugin that handles ``.nw`` files, runs it,
and attaches what it extracts:

.. include:: ../api/snippets/plugin_ingest/test_19_7.rst

The plugin's metadata is stored under its own key, ``nwchem``, alongside the
keys you set by hand, which are kept:

.. include:: ../api/snippets/plugin_ingest/test_19_8.rst

To ingest every file under a directory, add ``-r`` before the command. FAE
skips a file that has not changed since it was last ingested, so here only
``methane.nw`` is written:

.. include:: ../api/snippets/plugin_ingest/test_19_9.rst

See :doc:`custom_plugins` to write your own.

Finding Files
-------------

Search metadata with ``find``. It prints the path of every file whose metadata
matches the query:

.. include:: ../api/snippets/plugin_ingest/test_19_10.rst

.. include:: ../api/snippets/plugin_ingest/test_19_11.rst

Quote the whole query in single quotes; unquoted, the shell reads ``>`` and
``<`` as redirection. ``-r`` searches everything under the path, and must come
before ``find``.

``find`` does not print its results in alphabetical order: in a small
repository they come in the order the files were first given metadata. The
order is the same every time you run the same search, but can change as the
repository grows. Pipe the output through ``sort`` if you need it
alphabetical.

The output of ``find`` can be passed to ``get`` with ``-`` as the path, which
reads paths from standard input. ``get`` given several files lists them by
name, whatever order ``find`` printed them in:

.. include:: ../api/snippets/plugin_ingest/test_19_12.rst

Checking the Repository
-----------------------

``fae status`` summarizes the repository: where it is, how it is shared, how
many files are tracked, and the state of the daemon and the search cache.

.. include:: ../api/snippets/plugin_ingest/test_19_13.rst

Here the daemon is ``STOPPED`` because it was turned off for this run; nothing
in this guide needs it. With the daemon running, this section reads
``HEALTHY`` and says whether the daemon is watching this repository (see
:doc:`daemon`).

If a tracked file is moved or deleted while no daemon is watching, its
metadata is left behind, and ``fae status`` lists it under **Orphaned Metadata
Detected**, with a possible new location when it finds a file with identical
content. See :doc:`status`.
