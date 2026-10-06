A single unmapped path is given an empty document and edited, without a traceback.

.. code-block:: console

   $ cd 'actions' && FAE_REPO_EDITOR=/bin/true fae ./untracked.txt edit
   Exit code: 0
   INFO actions/untracked.txt: no metadata yet; created an empty document
   succeeded without a Python traceback
