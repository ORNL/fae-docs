.. _example_find_test_dir_test_4_2:

Example: Array contains multiple matches
----------------------------------------

Find files where tags array contains 'sweet' - matches multiple files

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'tags[]=="sweet"'
   file1.txt
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_4_2`` in the FAE test suite.
