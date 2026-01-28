.. _example_find_test_dir_test_6_1:

Example: Recursive search
-------------------------

Use -r flag to recursively search all files in directory tree

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'category=="fruit"'
   file1.txt
   file2.txt
   subdir1/file4.txt
   subdir2/file6.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_6_1`` in the FAE test suite.
