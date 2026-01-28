.. _example_find_test_dir_test_15_8:

Example: Array iteration string
-------------------------------

Array iteration works with string comparison

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[].name=="Alice"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_15_8`` in the FAE test suite.
