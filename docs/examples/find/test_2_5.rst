.. _example_find_test_dir_test_2_5:

Example: Not equal
------------------

Find files where price is not 10

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price!=10'
   file2.txt
   file3.json
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_2_5`` in the FAE test suite.
