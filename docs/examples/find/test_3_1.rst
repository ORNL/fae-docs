.. _example_find_test_dir_test_3_1:

Example: Nested key string equality
-----------------------------------

Query nested object property details.color

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.color=="red"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_1`` in the FAE test suite.
