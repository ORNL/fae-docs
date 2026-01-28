.. _example_find_test_dir_test_17_3:

Example: Name binding strings
-----------------------------

Name binding works with string comparisons on both sides

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].name=="Frank" and people[x].department=="Management"'
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_17_3`` in the FAE test suite.
