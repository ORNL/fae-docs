Metadata Commands
=================

Metadata commands read and write the metadata of files and directories. Each
names one or more paths first, then the action. Introduced in
:doc:`../user_guide/basic_usage`.

Syntax
------

.. code-block:: console

   $ fae <path>... [-r] <action> [arguments]
   $ fae - <action> [arguments]

``-r`` (``--recursive``) applies the action to everything under each
directory, and must come before the action. ``mv`` does not take it: a
directory always moves with everything in it. ``-`` reads the paths from
standard input, one per line, for every action except ``edit`` (see
:ref:`pipelines`).

.. list-table::
   :header-rows: 1
   :widths: 20 80

   * - Action
     - Effect
   * - :doc:`set <set_get/index>`
     - Set keys, or a whole document
   * - :doc:`get <set_get/index>`
     - Print the metadata, or one key
   * - :doc:`rm <rm/index>`
     - Remove one key, or all of a path's metadata
   * - :doc:`mv <mv/index>`
     - Move a file or directory, and its metadata with it
   * - :doc:`edit <edit/index>`
     - Edit the metadata in your editor
   * - :doc:`find <find/index>`
     - Print the paths whose metadata matches a query
   * - :doc:`ingest <ingest/index>`
     - Run a plugin and store the metadata it extracts

Tab completion is not an action, but has a page here:
:doc:`completion/index`.

.. toctree::
   :maxdepth: 2

   set_get/index
   rm/index
   edit/index
   find/index
   ingest/index
   mv/index
   completion/index
   plugin_ingest/index

.. toctree::
   :maxdepth: 2
   :caption: Error Handling

   tracebacks/index
