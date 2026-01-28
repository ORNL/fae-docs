.. _example_set_get_test_test_12_2:

Example: Key with hyphen
------------------------

Use hyphen in key name (requires quotes)

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set '{ "last-name": "Doe" }'

**Command:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get
   {
       "first_name": "John",
       "last-name": "Doe"
   }
   Output contains expected substring

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_12_2`` in the FAE test suite.
