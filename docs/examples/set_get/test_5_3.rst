.. _example_set_get_test_test_5_3:

Example: Empty array
--------------------

Set and retrieve an empty array

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'empty=[]'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "empty"
   [
   ]

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_5_3`` in the FAE test suite.
