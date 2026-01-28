.. _example_find_test_dir_test_20_1:

Example: Initial directory find
-------------------------------

Recursive find in nested directory structure

**Find files:**

.. code-block:: bash

   $ fae "dir_persist_test" -r find 'project=="alpha"'
   dir_persist_test/project_a/README.md
   dir_persist_test/project_a/src/main.py
   dir_persist_test/project_a/src/utils.py
   dir_persist_test/project_a/docs/guide.md
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_20_1`` in the FAE test suite.
