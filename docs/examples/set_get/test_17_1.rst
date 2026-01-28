.. _example_set_get_test_test_17_1:

Example: Unquoted keys
----------------------

Set JSON with unquoted keys (relaxed format)

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set '{ name: "test", value: 42 }'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "name"
   "test"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_17_1`` in the FAE test suite.
