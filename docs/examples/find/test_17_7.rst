.. _example_find_test_dir_test_17_7:

Example: Name binding range
---------------------------

Name binding for range query (between values)

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>=25 and people[x].age<=35'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_17_7`` in the FAE test suite.
