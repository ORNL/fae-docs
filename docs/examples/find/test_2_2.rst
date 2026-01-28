.. _example_find_test_dir_test_2_2:

Example: Greater than or equal
------------------------------

Find files where price >= 10

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price>=10'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_2_2`` in the FAE test suite.
