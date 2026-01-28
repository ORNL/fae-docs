.. _example_set_get_test_test_10_1:

Example: Array of objects
-------------------------

Set and retrieve an array of objects

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" set 'people=[{"name": "Alice", "age": 30}, {"name": "Bob", "age": 25}]'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people"
   [
       {
           "name": "Alice",
           "age": 30
       },
       {
           "name": "Bob",
           "age": 25
       }
   ]

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_10_1`` in the FAE test suite.
