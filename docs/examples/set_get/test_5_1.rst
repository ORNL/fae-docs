.. _example_set_get_test_test_5_1:

Example: Array of strings
-------------------------

Set and retrieve an array of strings

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'colors=["red", "green", "blue"]'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "colors"
   [
       "red",
       "green",
       "blue"
   ]

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_5_1`` in the FAE test suite.
