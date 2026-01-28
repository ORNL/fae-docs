.. _example_find_test_dir_test_14_3:

Example: Subdirectory glob no match
-----------------------------------

Glob at subdirectory level where no files match at that depth

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/subdir1/* find 'category=="vegetable"'
   (Expected: empty)
   Correctly returned empty

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_14_3`` in the FAE test suite.
