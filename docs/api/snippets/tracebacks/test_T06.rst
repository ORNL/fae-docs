A missing editor must be described without leaking EditException.

.. code-block:: console

   $ cd 'actions' && FAE_REPO_EDITOR=definitely-not-an-editor fae ./tracked.txt edit
   Exit code: 1
   ERROR Editor 'definitely-not-an-editor' not found or is not executable. Environment variables can be used to specify a valid editor, e.g. export FAE_REPO_EDITOR=not_an_editor
   failed cleanly without a Python traceback
