.. _example_find_test_dir_test_23_2:

Example: Parentheses AND before OR
----------------------------------

Use parentheses to group AND: red OR (blue AND small)

**Find files:**

.. code-block:: bash

   $ fae precedence_test_dir/*.txt find 'color=="red" or (color=="blue" and size=="small")'
   precedence_test_dir/item1.txt
   precedence_test_dir/item3.txt
   precedence_test_dir/item4.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_23_2`` in the FAE test suite.
