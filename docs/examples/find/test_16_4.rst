.. _example_find_test_dir_test_16_4:

Example: Specific both indices
------------------------------

Specific indices on both outer and inner arrays

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[0].employees[1].level==5'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_16_4`` in the FAE test suite.
