.. _example_find_test_dir_test_19_7:

Example: Numeric query orphaned
-------------------------------

Numeric queries work on orphaned metadata

**Find files:**

.. code-block:: bash

   $ fae "orphan_test_dir" -r find 'expire_days>0'
   orphan_test_dir/temp1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_19_7`` in the FAE test suite.
