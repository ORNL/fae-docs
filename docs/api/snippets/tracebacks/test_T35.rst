The installed entry point must not dump an import traceback.

.. code-block:: console

   $ PYTHONPATH='import-block' fae version
   Exit code: 1
   ERROR fae cannot start: a module it needs is missing (No module named jq (injected)).
     Reinstall fae into this Python environment.
   failed cleanly without a Python traceback
