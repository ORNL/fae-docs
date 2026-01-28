.. _example_find_test_dir_test_16_6:

Example: Nested array no match
------------------------------

Query on nested array with no matches

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'company.departments[].employees[].level>10'
   (Expected: empty)
   Correctly returned empty

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_16_6`` in the FAE test suite.
