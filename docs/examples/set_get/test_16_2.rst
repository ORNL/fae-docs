.. _example_set_get_test_test_16_2:

Example: Update preserves other properties
------------------------------------------

Update single property without affecting others

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set 'b=20'

**Command:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get
   {
       "a": 1,
       "b": 20,
       "c": 3
   }

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_16_2`` in the FAE test suite.
