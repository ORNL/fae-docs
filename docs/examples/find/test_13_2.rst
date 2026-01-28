.. _example_find_test_dir_test_13_2:

Example: Recursive with AND
---------------------------

Recursive search combined with AND operator

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'category=="fruit" and price>12'
   subdir1/file4.txt
   subdir2/file6.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_13_2`` in the FAE test suite.
