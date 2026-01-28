.. _example_find_test_dir_test_21_2:

Example: Find by depth range
----------------------------

Find files within specific depth range

**Find files:**

.. code-block:: bash

   $ fae "deep_nest_test" -r find 'depth>=3 and depth<=4'
   deep_nest_test/a/b/c/level3.txt
   deep_nest_test/a/b/c/d/level4.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_21_2`` in the FAE test suite.
