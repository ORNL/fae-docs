.. _example_find_test_dir_test_6_2:

Example: Recursive with comparison
----------------------------------

Recursive search with numeric comparison finds nested files

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'price>10'
   subdir1/file4.txt
   subdir2/file6.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_6_2`` in the FAE test suite.
