.. _example_set_get_test_test_5_6:

Example: Nested arrays
----------------------

Set and retrieve nested arrays

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'nested=[[1, 2], [3, 4], [5, 6]]'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "nested"
   [
       [
           1,
           2
       ],
       [
           3,
           4
       ],
       [
           5,
           6
       ]
   ]

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_5_6`` in the FAE test suite.
