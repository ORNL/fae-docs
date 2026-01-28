.. _example_set_get_test_test_5_2:

Example: Array of numbers
-------------------------

Set and retrieve an array of integers

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'numbers=[1, 2, 3, 4, 5]'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "numbers"
   [
       1,
       2,
       3,
       4,
       5
   ]

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_5_2`` in the FAE test suite.
