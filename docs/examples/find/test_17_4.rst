.. _example_find_test_dir_test_17_4:

Example: Name binding no single match
-------------------------------------

Returns empty when no single element satisfies both conditions

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[x].age>40 and people[x].department=="Engineering"'
   (Expected: empty)
   Correctly returned empty

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_17_4`` in the FAE test suite.
