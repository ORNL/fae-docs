.. _example_set_get_test_test_12_4:

Example: Key with dots
----------------------

Use dots in key name (requires bracket notation)

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "dotted.key": "value" }'

**Command:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get
   {
       "first_name": "John",
       "last-name": "Doe",
       "123key": "value",
       "dotted.key": "value"
   }
   Output contains expected substring

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_12_4`` in the FAE test suite.
