.. _example_set_get_test_test_11_4:

Example: Access nested array
----------------------------

Retrieve array from within nested structure

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees"
   [
       {
           "name": "Alice",
           "level": 3
       },
       {
           "name": "Bob",
           "level": 6
       }
   ]

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_11_4`` in the FAE test suite.
