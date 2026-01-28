.. _example_set_get_test_test_20_1:

Example: Get non-existent key
-----------------------------

Attempt to get a key that doesn't exist

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" get "nonexistent" 2>&1
   null
   Info test - output: null

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_20_1`` in the FAE test suite.
