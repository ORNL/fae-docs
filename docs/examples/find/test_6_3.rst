.. _example_find_test_dir_test_6_3:

Example: Recursive search vegetables
------------------------------------

Find all vegetables recursively including deeply nested files

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'category=="vegetable"'
   file3.json
   subdir1/nested/file5.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_6_3`` in the FAE test suite.
