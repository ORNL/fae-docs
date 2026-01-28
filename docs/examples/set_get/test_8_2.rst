.. _example_set_get_test_test_8_2:

Example: Deep nesting
---------------------

Access deeply nested object

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "user.address"
   {
       "city": "New York",
       "zip": "10001"
   }

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_2`` in the FAE test suite.
