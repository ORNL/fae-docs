.. _example_set_get_test_test_9_1:

Example: Object with array property
-----------------------------------

Set array as property of nested object

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" set 'user.tags=["admin", "active"]'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays_in_objects.txt" get "user.tags"
   [
       "admin",
       "active"
   ]

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_9_1`` in the FAE test suite.
