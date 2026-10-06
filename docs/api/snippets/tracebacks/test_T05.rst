Edit must reject an outside path without leaking EditException.

.. code-block:: console

   $ cd 'actions' && FAE_REPO_EDITOR=/bin/true fae 'outside/outside.txt' edit
   Exit code: 1
   ERROR File is not in a fae repo outside/outside.txt
   failed cleanly without a Python traceback
