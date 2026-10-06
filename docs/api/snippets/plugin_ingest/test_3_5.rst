Naming a plugin that is not installed must be refused without a traceback.

.. code-block:: console

   $ cd 'repo' && fae ./sample.tlog ingest --use fae-does-not-exist
   Exit code: 1
   0 files matched for ingestion; 0 parallel ingestion workers; execution mode: one-shot.
   ERROR repo/sample.tlog: fae-does-not-exist is not installed in repo, the repository that owns it.
   Installed there:
    - fae_badplug
    - fae_testplug
   ERROR nothing was ingested: all 1 file(s) failed.
   completed without a Python traceback
