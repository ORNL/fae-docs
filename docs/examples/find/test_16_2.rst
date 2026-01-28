.. _example_find_test_dir_test_16_2:

Example: Specific outer iterate inner
-------------------------------------

Specific index on outer array, iterate inner array

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[0].employees[].level>=3'
   file1.txt
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_16_2`` in the FAE test suite.
