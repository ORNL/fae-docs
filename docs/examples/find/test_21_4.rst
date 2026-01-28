.. _example_find_test_dir_test_21_4:

Example: Deep removal persists
------------------------------

All metadata persists after removing middle of tree

**Find files:**

.. code-block:: bash

   $ fae "deep_nest_test" -r find 'depth>=0'
   deep_nest_test/root.txt
   deep_nest_test/a/level1.txt
   deep_nest_test/a/b/level2.txt
   deep_nest_test/a/b/c/level3.txt
   deep_nest_test/a/b/c/d/level4.txt
   deep_nest_test/a/b/c/d/e/level5.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_21_4`` in the FAE test suite.
