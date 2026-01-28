.. _example_find_test_dir_test_5_3:

Example: OR operator
--------------------

Use 'or' to match either condition: name=apple OR name=banana

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'name=="apple" or name=="banana"'
   file1.txt
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_5_3`` in the FAE test suite.
