Ingest
======

FAE provides metadata ingestion, if metadata is embedded in a file
an ingestion plugin can be specefied to automatically extract it.

The ``Ingest`` Command
--------------------

Grabs metadata from files and extracts it to FAE metadata.

Basic Syntax
^^^^^^^^^^^^

.. code-block:: console

   $ fae <directory> ingest [options]

Recursive ingestion:

.. code-block:: console

   $ fae <directory> -r ingest


Globbing used with ingestion

.. code-block:: console

   $ fae *.pdb -r ingest


The ``ingest`` Command
^^^^^^^^^^^^^^^^^^^^^^

Once a plugin is installed, use the ``ingest`` command to extract metadata:

.. code-block:: console

   $ fae <file_pattern> ingest

Recursive ingestion:

.. code-block:: console

   $ fae *.nw -r ingest

Specifying a Plugin
^^^^^^^^^^^^^^^^^^^

If multiple plugins support the same file type, you can explicitly select which plugin to use during ingestion.

.. code-block:: console

   $ fae ./data.h5 ingest --name hdf5_extractor


Applying Extracted Metadata to Another File
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Metadata extracted from one file can be reused when ingesting another file by specifying a source file with the ``--from`` option. This is useful when multiple files share the same metadata structure.

.. code-block:: console

   $ fae ./model.data ingest --name hdf5_extractor --from ./data.h5


