.. _example_find_test_dir_test_7_4:

Example: Wildcard skips directories
-----------------------------------

When \* includes directories, they are skipped without -r flag

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/* find 'category=="fruit"'
   file1.txt
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_7_4`` in the FAE test suite.
