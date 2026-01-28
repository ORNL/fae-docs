.. _example_set_get_test_test_16_3:

Example: Add property preserves existing
----------------------------------------

Add new property without affecting existing ones

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set 'd=4'

**Command:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get
   {
       "a": 1,
       "b": 20,
       "c": 3,
       "d": 4
   }

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_16_3`` in the FAE test suite.
