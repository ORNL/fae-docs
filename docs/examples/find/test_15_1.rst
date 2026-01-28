.. _example_find_test_dir_test_15_1:

Example: Array iteration any > 40
---------------------------------

Array iteration [] matches if ANY element satisfies condition

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[].age>40'
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_15_1`` in the FAE test suite.
