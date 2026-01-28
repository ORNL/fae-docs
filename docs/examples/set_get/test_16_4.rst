.. _example_set_get_test_test_16_4:

Example: Nested update preserves siblings
-----------------------------------------

Update nested property without affecting siblings

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested_update.txt" set 'parent.child1="ONE"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested_update.txt" get "parent"
   {
       "child1": "ONE",
       "child2": "two"
   }

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_16_4`` in the FAE test suite.
