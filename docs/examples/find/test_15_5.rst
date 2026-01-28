.. _example_find_test_dir_test_15_5:

Example: Specific index [1]
---------------------------

Access second element with [1] index

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[1].age>30'
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_15_5`` in the FAE test suite.
