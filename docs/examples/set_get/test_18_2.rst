.. _example_set_get_test_test_18_2:

Example: Files isolated
-----------------------

Verify metadata doesn't leak between files

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/multi2.txt" get "unique" 2>&1 || echo ''
   null
   Output contains expected substring

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_18_2`` in the FAE test suite.
