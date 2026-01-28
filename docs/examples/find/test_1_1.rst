.. _example_find_test_dir_test_1_1:

Example: Simple string equality
-------------------------------

Find files where name equals 'apple' using glob pattern

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'name=="apple"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_1`` in the FAE test suite.
