.. _example_set_get_test_test_15_2:

Example: Get all with nested
----------------------------

Retrieve all metadata including nested structures

**Command:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/get_all_nested.txt" get
   {
       "user": {
           "name": "Alice",
           "age": 30
       },
       "settings": {
           "theme": "dark"
       }
   }

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_15_2`` in the FAE test suite.
