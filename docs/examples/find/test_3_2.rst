.. _example_find_test_dir_test_3_2:

Example: Nested key numeric comparison
--------------------------------------

Find files where nested details.weight > 100

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'details.weight>100'
   file1.txt
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_2`` in the FAE test suite.
