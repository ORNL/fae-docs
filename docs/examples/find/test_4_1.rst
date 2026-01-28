.. _example_find_test_dir_test_4_1:

Example: Array contains value
-----------------------------

Find files where tags array contains 'red' using [] iterator syntax

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'tags[]=="red"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_4_1`` in the FAE test suite.
