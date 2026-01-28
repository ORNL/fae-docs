.. _example_find_test_dir_test_8_2:

Example: Recursive subdirectory
-------------------------------

Use -r on subdirectory to search it and all nested directories

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" -r find 'price>5'
   subdir1/file4.txt
   subdir1/nested/file5.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_2`` in the FAE test suite.
