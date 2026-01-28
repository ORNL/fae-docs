.. _example_find_test_dir_test_17_2:

Example: Name binding strict match
----------------------------------

Name binding prevents false positives from different elements

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>=35 and people[x].department=="Engineering"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_17_2`` in the FAE test suite.
