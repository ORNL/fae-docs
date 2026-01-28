.. _example_find_test_dir_test_11_3:

Example: Files from different subdirs
-------------------------------------

Specify files from different subdirectories

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1/file4.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/subdir2/file6.txt" find 'category=="fruit"'
   subdir1/file4.txt
   subdir2/file6.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_11_3`` in the FAE test suite.
