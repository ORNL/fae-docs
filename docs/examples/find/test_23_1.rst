.. _example_find_test_dir_test_23_1:

Example: Parentheses OR before AND
----------------------------------

Use parentheses to group OR: (red OR blue) AND large

**Find files:**

.. code-block:: bash

   $ fae precedence_test_dir/*.txt find '(color=="red" or color=="blue") and size=="large"'
   precedence_test_dir/item1.txt
   precedence_test_dir/item2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_23_1`` in the FAE test suite.
