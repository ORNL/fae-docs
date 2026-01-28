.. _example_set_get_test_test_12_3:

Example: Key starting with number
---------------------------------

Use number at start of key name (requires quotes)

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "123key": "value" }'

**Command:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get
   {
       "first_name": "John",
       "last-name": "Doe",
       "123key": "value"
   }
   Output contains expected substring

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_12_3`` in the FAE test suite.
