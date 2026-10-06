An explicit unknown plugin must produce a concise diagnostic.

.. code-block:: console

   $ cd 'actions' && fae ./untracked.txt ingest --use definitely-not-installed
   Exit code: 1
   0 files matched for ingestion; 0 parallel ingestion workers; execution mode: one-shot.
   ERROR actions/untracked.txt: definitely-not-installed is not installed in actions, the repository that owns it.
     Install it there: cd actions && fae plugin install <path>
   ERROR nothing was ingested: all 1 file(s) failed.
   failed cleanly without a Python traceback
