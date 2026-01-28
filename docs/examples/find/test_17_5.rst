.. _example_find_test_dir_test_17_5:

Example: Name binding with OR
-----------------------------

Name binding works with OR operator

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].name=="Alice" or people[x].age>40'
   file1.txt
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_17_5`` in the FAE test suite.
