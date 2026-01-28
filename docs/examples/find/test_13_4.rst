.. _example_find_test_dir_test_13_4:

Example: Recursive with OR
--------------------------

Recursive search combined with OR operator

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'name=="apple" or name=="fig"'
   file1.txt
   subdir2/file6.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_13_4`` in the FAE test suite.
