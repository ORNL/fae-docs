.. _example_find_test_dir_test_7_3:

Example: Wildcard with query
----------------------------

Combine glob pattern with numeric query

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'price<=5'
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_7_3`` in the FAE test suite.
