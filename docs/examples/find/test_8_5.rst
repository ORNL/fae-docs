.. _example_find_test_dir_test_8_5:

Example: Multiple directories skipped
-------------------------------------

Multiple directory arguments without -r are all skipped

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir/subdir1" "/home/cloud/fae_test_suite/tests/find_test_dir/subdir2" find 'category=="fruit"'
   (Expected: empty)
   Correctly returned empty

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_5`` in the FAE test suite.
