Among several paths an unmapped one is skipped with a warning, not a traceback.

.. code-block:: console

   $ cd 'actions' && FAE_REPO_EDITOR=/bin/true fae ./tracked.txt ./untracked3.txt edit
   Exit code: 0
   WARNING actions/untracked3.txt: not tracked (no metadata to edit); skipping
   succeeded without a Python traceback
