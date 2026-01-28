.. _example_find_test_dir_test_9_3:

Example: Query for negative
---------------------------

Numeric comparison works with negative values

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file2.txt" find 'discount<0'
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_9_3`` in the FAE test suite.
