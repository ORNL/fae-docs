.. _example_set_get_test_test_12_1:

Example: Key with underscore
----------------------------

Use underscore in key name

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" set 'first_name="John"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/special_keys.txt" get "first_name"
   "John"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_12_1`` in the FAE test suite.
