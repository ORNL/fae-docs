.. _example_find_test_dir_test_19_3:

Example: Existing file still works
----------------------------------

Query on existing file unaffected by orphaned metadata

**Find files:**

.. code-block:: bash

   $ fae "orphan_test_dir/temp2.txt" find 'type=="permanent"'
   orphan_test_dir/temp2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_19_3`` in the FAE test suite.
