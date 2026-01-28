.. _example_find_test_dir_test_8_6:

Example: Mix file and directory
-------------------------------

When mixing files and directories, only files are searched without -r

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" find 'category=="fruit"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_6`` in the FAE test suite.
