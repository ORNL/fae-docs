.. _example_find_test_dir_test_15_7:

Example: Index out of bounds
----------------------------

Index beyond array length returns no matches

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'people[10].age>0'
   (Expected: empty)
   Correctly returned empty

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_15_7`` in the FAE test suite.
