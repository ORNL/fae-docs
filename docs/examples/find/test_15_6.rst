.. _example_find_test_dir_test_15_6:

Example: Specific index [3]
---------------------------

Access fourth element - only exists in file1

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[3].age<20'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_15_6`` in the FAE test suite.
