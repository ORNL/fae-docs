.. _example_find_test_dir_test_3_3:

Example: Nested key different value
-----------------------------------

Query for details.color equals yellow

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.color=="yellow"'
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_3`` in the FAE test suite.
