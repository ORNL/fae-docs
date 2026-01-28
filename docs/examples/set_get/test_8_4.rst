.. _example_set_get_test_test_8_4:

Example: Get entire nested structure
------------------------------------

Retrieve complete nested object hierarchy

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "a"
   {
       "b": {
           "c": {
               "d": {
                   "e": {
                       "f": "deep"
                   }
               }
           }
       }
   }

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_4`` in the FAE test suite.
