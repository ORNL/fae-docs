.. _example_find_test_dir_test_11_2:

Example: Multiple files partial match
-------------------------------------

Only matching files are returned when querying multiple

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" "/home/cloud/fae_test_suite/tests/find_test_dir/file3.json" find 'category=="fruit"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_11_2`` in the FAE test suite.
