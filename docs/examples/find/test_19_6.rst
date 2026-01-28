.. _example_find_test_dir_test_19_6:

Example: All files deleted
--------------------------

All metadata remains after all files deleted

**Find files:**

.. code-block:: bash

   $ fae "orphan_test_dir" -r find 'type=="temporary" or type=="permanent"'
   orphan_test_dir/temp1.txt
   orphan_test_dir/temp2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_19_6`` in the FAE test suite.
