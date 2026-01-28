.. _example_set_get_test_test_11_2:

Example: Access deeply nested value
-----------------------------------

Navigate through complex nested structure

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees[1].name"
   "Bob"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_11_2`` in the FAE test suite.
