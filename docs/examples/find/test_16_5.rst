.. _example_find_test_dir_test_16_5:

Example: Nested array string
----------------------------

String comparison on nested array property

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[].name=="Sales"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_16_5`` in the FAE test suite.
