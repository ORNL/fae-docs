.. _example_find_test_dir_test_17_1:

Example: Name binding same element
----------------------------------

Name binding [x] ensures SAME element satisfies all conditions

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>30 and people[x].department=="Engineering"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_17_1`` in the FAE test suite.
