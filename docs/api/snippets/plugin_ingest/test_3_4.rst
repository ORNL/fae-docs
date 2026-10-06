A plugin that exits nonzero must be reported without a traceback.

.. code-block:: console

   $ cd 'repo' && fae ./crash.bad ingest
   Exit code: 1
   1 file matched for ingestion; 1 parallel ingestion worker; execution mode: one-shot.
   ERROR repo/crash.bad (plugin fae_badplug): Plugin fae_badplug failed: boom
   ERROR nothing was ingested: all 1 file(s) failed.
   completed without a Python traceback
