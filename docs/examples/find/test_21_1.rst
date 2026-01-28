.. _example_find_test_dir_test_21_1:

Example: Find deep category
---------------------------

Find files at deepest nesting levels

**Find files:**

.. code-block:: bash

   $ fae "deep_nest_test" -r find 'category=="deep"'
   deep_nest_test/a/b/c/d/level4.txt
   deep_nest_test/a/b/c/d/e/level5.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_21_1`` in the FAE test suite.
