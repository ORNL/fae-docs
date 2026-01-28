.. _example_set_get_test_test_16_1:

Example: Initial structure
--------------------------

Set initial object structure

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" set '{"a": 1, "b": 2, "c": 3}'

**Command:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/updates.txt" get
   {
       "a": 1,
       "b": 2,
       "c": 3
   }

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_16_1`` in the FAE test suite.
