.. _example_find_test_dir_test_16_1:

Example: Nested array iteration
-------------------------------

Iterate through nested arrays with [][]

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[].employees[].level>4'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_16_1`` in the FAE test suite.
