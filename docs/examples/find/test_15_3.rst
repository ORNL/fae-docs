.. _example_find_test_dir_test_15_3:

Example: Array iteration all match
----------------------------------

All files match when condition is broad enough

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[].age>0'
   file1.txt
   file2.txt
   file3.json
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_15_3`` in the FAE test suite.
