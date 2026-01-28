.. _example_set_get_test_test_10_2:

Example: Access object in array
-------------------------------

Access entire object at specific array index

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/objects_in_arrays.txt" get "people[0]"
   {
       "name": "Alice",
       "age": 30
   }

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_10_2`` in the FAE test suite.
