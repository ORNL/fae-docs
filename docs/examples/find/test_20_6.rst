.. _example_find_test_dir_test_20_6:

Example: Python language persists
---------------------------------

Language metadata persists after directory deletion

**Find files:**

.. code-block:: bash

   $ fae "dir_persist_test" -r find 'language=="python"'
   dir_persist_test/project_a/src/main.py
   dir_persist_test/project_a/src/utils.py
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_20_6`` in the FAE test suite.
