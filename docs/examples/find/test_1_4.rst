.. _example_find_test_dir_test_1_4:

Example: Multiple matches
-------------------------

Find all files with category 'fruit' - returns multiple matches

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'category=="fruit"'
   file1.txt
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_4`` in the FAE test suite.
