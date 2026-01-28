.. _example_find_test_dir_test_17_9:

Example: Binding with recursive
-------------------------------

Name binding works with recursive search

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'people[x].age>30 and people[x].department=="Engineering"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_17_9`` in the FAE test suite.
