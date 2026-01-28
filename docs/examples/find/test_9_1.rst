.. _example_find_test_dir_test_9_1:

Example: Query with spaces
--------------------------

String values can contain spaces when properly quoted

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt" find 'description=="a red apple"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_9_1`` in the FAE test suite.
