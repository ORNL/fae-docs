.. _example_find_test_dir_test_13_3:

Example: Wildcard with AND
--------------------------

Glob pattern combined with AND conditions

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'category=="fruit" and price<8'
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_13_3`` in the FAE test suite.
