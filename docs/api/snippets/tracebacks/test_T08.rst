Ingest must reject an outside target without leaking IngestException.

.. code-block:: console

   $ cd 'actions' && fae 'outside/outside.txt' ingest --use working
   Exit code: 1
   ERROR Ingest failure, File is not in a fae repo outside/outside.txt
   failed cleanly without a Python traceback
