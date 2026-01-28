.. _example_find_test_dir_test_5_2:

Example: AND operator multiple matches
--------------------------------------

AND with broader conditions returns multiple files

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'category=="fruit" and price>=5'
   file1.txt
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_5_2`` in the FAE test suite.
