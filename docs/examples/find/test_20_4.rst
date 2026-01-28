.. _example_find_test_dir_test_20_4:

Example: After project removal
------------------------------

Metadata persists after entire project directory removed

**Find files:**

.. code-block:: bash

   $ fae "dir_persist_test" -r find 'type=="source"'
   dir_persist_test/project_a/src/main.py
   dir_persist_test/project_a/src/utils.py
   dir_persist_test/project_b/src/app.js
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_20_4`` in the FAE test suite.
