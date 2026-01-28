.. _example_set_get_test_test_17_2:

Example: Single quoted strings
------------------------------

Set JSON with single-quoted string values

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" set "{ flavor: 'vanilla' }"

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/json_formats.txt" get "flavor"
   "vanilla"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_17_2`` in the FAE test suite.
