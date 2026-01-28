.. _example_find_test_dir_test_8_4:

Example: Explicit nested file
-----------------------------

Directly specify a deeply nested file path

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1/nested/file5.txt" find 'name=="eggplant"'
   subdir1/nested/file5.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_4`` in the FAE test suite.
