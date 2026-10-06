An unmapped target is given metadata and ingested into, not refused.

.. code-block:: console

   $ cd 'actions' && fae ./untracked2.txt ingest --use working
   Exit code: 0
   1 file matched for ingestion; 1 parallel ingestion worker; execution mode: one-shot.
   Files and Directories Ingested:
   [32m- actions/untracked2.txt using working plugin[0m
   succeeded without a Python traceback
