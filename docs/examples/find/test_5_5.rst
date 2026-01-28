.. _example_find_test_dir_test_5_5:

Example: AND with nested keys
-----------------------------

Combine nested key conditions with AND

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.color=="red" and price==10'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_5_5`` in the FAE test suite.
