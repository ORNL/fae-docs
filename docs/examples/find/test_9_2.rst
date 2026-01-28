.. _example_find_test_dir_test_9_2:

Example: Query for zero
-----------------------

Numeric comparison works correctly with zero value

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'quantity==0'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_9_2`` in the FAE test suite.
