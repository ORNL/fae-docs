.. _example_find_test_dir_test_2_1:

Example: Greater than
---------------------

Find files where price is greater than 8

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price>8'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_2_1`` in the FAE test suite.
