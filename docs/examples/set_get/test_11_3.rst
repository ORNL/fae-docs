.. _example_set_get_test_test_11_3:

Example: Set deeply nested value
--------------------------------

Modify value deep within nested structure

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" set 'company.departments[0].employees[1].level=6'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get "company.departments[0].employees[1].level"
   6

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_11_3`` in the FAE test suite.
