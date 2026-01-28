.. _example_find_test_dir_test_8_3:

Example: Subdirectory glob
--------------------------

Use glob to search immediate contents of subdirectory

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/subdir1/*.txt find 'category=="fruit"'
   subdir1/file4.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_3`` in the FAE test suite.
