.. _example_set_get_test_test_21_3:

Example: String preserved (zip code)
------------------------------------

Verify quoted string stays as string even if numeric-looking

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/types.txt" set 'zip="00123"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/types.txt" get "zip"
   "00123"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_21_3`` in the FAE test suite.
