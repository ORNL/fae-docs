.. _example_find_test_dir_test_17_15b:

Example: test\_17\_15b
----------------------

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[item].age>30 and people[item].department=="Engineering"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_17_15b`` in the FAE test suite.
