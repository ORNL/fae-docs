.. _example_find_test_dir_test_5_4:

Example: OR with different fields
---------------------------------

OR can combine conditions on different fields

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'price<4 or name=="apple"'
   file1.txt
   file3.json
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_5_4`` in the FAE test suite.
