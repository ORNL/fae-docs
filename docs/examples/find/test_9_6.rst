.. _example_find_test_dir_test_9_6:

Example: Single file match
--------------------------

Search single explicit file that matches

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'name=="apple"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_9_6`` in the FAE test suite.
