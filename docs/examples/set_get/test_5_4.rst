.. _example_set_get_test_test_5_4:

Example: Mixed type array
-------------------------

Set and retrieve an array with mixed types

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'mixed=["text", 42, true, null]'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "mixed"
   [
       "text",
       42,
       true,
       null
   ]

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_5_4`` in the FAE test suite.
