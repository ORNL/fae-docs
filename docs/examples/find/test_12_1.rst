.. _example_find_test_dir_test_12_1:

Example: Deep nesting query
---------------------------

Query deeply nested object path with multiple levels

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'level1.level2.level3.value=="deep"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_12_1`` in the FAE test suite.
