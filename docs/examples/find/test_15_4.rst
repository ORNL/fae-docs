.. _example_find_test_dir_test_15_4:

Example: Specific index [0]
---------------------------

Access specific array index with [0] for first element

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[0].age>20'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_15_4`` in the FAE test suite.
