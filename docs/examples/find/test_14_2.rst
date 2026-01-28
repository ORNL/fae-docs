.. _example_find_test_dir_test_14_2:

Example: Recursive from subdirectory
------------------------------------

Recursive search starting from a subdirectory

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" -r find 'category=="vegetable"'
   subdir1/nested/file5.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_14_2`` in the FAE test suite.
