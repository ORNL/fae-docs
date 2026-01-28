.. _example_find_test_dir_test_13_1:

Example: Multiple nested AND
----------------------------

AND with multiple nested key conditions

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.color=="red" and details.weight>100'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_13_1`` in the FAE test suite.
