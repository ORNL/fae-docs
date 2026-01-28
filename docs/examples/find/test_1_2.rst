.. _example_find_test_dir_test_1_2:

Example: String equality different value
----------------------------------------

Find files where name equals 'banana'

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'name=="banana"'
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_2`` in the FAE test suite.
