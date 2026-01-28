.. _example_set_get_test_test_10_5:

Example: Add new object to array
--------------------------------

Append new object to array

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people[2]={"name": "Charlie", "age": 35}'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[2].name"
   "Charlie"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_10_5`` in the FAE test suite.
