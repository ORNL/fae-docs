.. _example_set_get_test_test_3_3:

Example: Boolean True (capitalized)
-----------------------------------

Set boolean with capitalized True

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'enabled=True'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "enabled"
   true

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_3`` in the FAE test suite.
