.. _example_find_test_dir_test_5_1:

Example: AND operator
---------------------

Combine conditions with 'and': category=fruit AND price>8

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'category=="fruit" and price>8'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_5_1`` in the FAE test suite.
