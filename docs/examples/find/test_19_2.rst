.. _example_find_test_dir_test_19_2:

Example: Deleted file findable
------------------------------

Single deleted file's metadata remains findable

**Find files:**

.. code-block:: bash

   $ fae "orphan_test_dir" -r find 'type=="temporary"'
   orphan_test_dir/temp1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_19_2`` in the FAE test suite.
