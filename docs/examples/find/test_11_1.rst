.. _example_find_test_dir_test_11_1:

Example: Multiple explicit files
--------------------------------

Specify multiple file paths directly

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/file2.txt" find 'category=="fruit"'
   file1.txt
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_11_1`` in the FAE test suite.
