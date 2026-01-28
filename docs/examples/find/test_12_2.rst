.. _example_find_test_dir_test_12_2:

Example: Deep nesting numeric
-----------------------------

Numeric comparison on deeply nested property

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'stats.sales.q1.total>=1000'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_12_2`` in the FAE test suite.
