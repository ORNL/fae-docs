CLI Reference
=============

Complete command-line interface reference for FAE.

Global Options
--------------

These options are available for all commands:

.. code-block:: text

   -h, --help          Show help message and exit

Reading Paths from Standard Input
---------------------------------

``get``, ``set``, ``rm``, ``find`` and ``ingest`` accept ``-`` in place of a
path: the paths are then read from standard input, one per line, so the output
of ``fae find`` can be piped into them. See :ref:`pipelines`.

.. _exit-codes:

Exit Codes
----------

FAE uses a few exit codes beyond 0 and 1 so that scripts can tell apart
cases they should handle differently.

.. list-table::
   :header-rows: 1
   :widths: 8 46 46

   * - Code
     - Meaning
     - What a script should do
   * - ``0``
     - Success. ``get`` of a key that holds ``null`` is a value, and exits 0.
       With several files, ``get`` exits 0 if at least one has the key.
     - Continue.
   * - ``1``
     - Something went wrong.
     - Read the message on stderr.
   * - ``2``
     - The command line could not be parsed.
     - Fix the command.
   * - ``3``
     - ``get`` found nothing: the key is absent, or the file has no
       metadata. Not an error; stdout is empty and stderr says which.
     - Treat as "not found".
   * - ``65``
     - ``find`` printed results, but skipped metadata it could not read.
     - The results are usable but may be incomplete; run ``fae status``.
   * - ``73``
     - ``fae share set`` recorded the policy but could not fix every entry;
       the ones left are named with their owners.
     - Each named owner runs ``fae share set``.
   * - ``75``
     - A change lost to other writers on every retry; nothing was saved.
     - Safe to run again.
   * - ``77``
     - You are not a member of the repository's group.
     - Do not retry; ask to be added to the group.
   * - ``78``
     - Recording this file would expose it to people who cannot read it.
     - Change the file's permissions or group, or make the repository
       private. See :doc:`../user_guide/sharing`.

Commands
--------

FAE cli has two interfaces one for general FAE repo commands and metadata commands. Metadata operations/commands are always specified after a POSIX path.

.. toctree::
   :maxdepth: 3
   :caption: Operational Modes

   ./operations
   ./metadata_operations

