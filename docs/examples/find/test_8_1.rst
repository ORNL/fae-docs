.. _example_find_test_dir_test_8_1:

Example: Directory without -r skipped
-------------------------------------

Passing a directory path without -r flag results in directory being skipped

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" find 'category=="fruit"'
   (Expected: empty)
   Correctly returned empty

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_1`` in the FAE test suite.
