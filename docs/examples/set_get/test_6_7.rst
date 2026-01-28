.. _example_set_get_test_test_6_7:

Example: Append to array
------------------------

Add element to array at new index

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" set 'items[5]="f"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items"
   [
       "a",
       "B",
       "c",
       "d",
       "e",
       "f"
   ]

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_6_7`` in the FAE test suite.
