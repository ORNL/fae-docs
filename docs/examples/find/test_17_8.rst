.. _example_find_test_dir_test_17_8:

Example: Three conditions binding
---------------------------------

Name binding with three conditions on same element

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>20 and people[x].age<40 and people[x].department=="Engineering"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_17_8`` in the FAE test suite.
