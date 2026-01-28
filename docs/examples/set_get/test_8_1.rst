.. _example_set_get_test_test_8_1:

Example: Set nested value with dot notation
-------------------------------------------

Create nested object structure using dot notation

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'user.name="Alice"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "user.name"
   "Alice"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_1`` in the FAE test suite.
