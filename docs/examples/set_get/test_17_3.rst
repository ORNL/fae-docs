.. _example_set_get_test_test_17_3:

Example: Trailing commas
------------------------

Set JSON with trailing commas (if supported)

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set '{ "item1": 1, "item2": 2, }'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "item1"
   1

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_17_3`` in the FAE test suite.
