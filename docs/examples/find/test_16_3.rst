.. _example_find_test_dir_test_16_3:

Example: Iterate outer specific inner
-------------------------------------

Iterate outer array, specific index on inner

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[].employees[0].level==3'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_16_3`` in the FAE test suite.
