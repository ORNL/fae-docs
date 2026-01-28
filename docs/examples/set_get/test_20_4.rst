.. _example_set_get_test_test_20_4:

Example: Array out of bounds
----------------------------

Access array index beyond array length

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/errors.txt" get "arr[100]" 2>&1
   null
   Info test - output: null

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_20_4`` in the FAE test suite.
