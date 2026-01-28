.. _example_find_test_dir_test_17_15c:

Example: test\_17\_15c
----------------------

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[elem].age>30 and people[elem].department=="Engineering"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_17_15c`` in the FAE test suite.
