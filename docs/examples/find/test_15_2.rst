.. _example_find_test_dir_test_15_2:

Example: Array iteration any > 20
---------------------------------

Multiple files can match when any element satisfies condition

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[].age>20'
   file1.txt
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_15_2`` in the FAE test suite.
