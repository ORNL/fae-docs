.. _example_set_get_test_test_6_6:

Example: Set element by index
-----------------------------

Modify array element at specific index

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" set 'items[1]="B"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/array_index.txt" get "items[1]"
   "B"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_6_6`` in the FAE test suite.
