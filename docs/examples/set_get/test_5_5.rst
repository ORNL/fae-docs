.. _example_set_get_test_test_5_5:

Example: Single element array
-----------------------------

Set and retrieve a single-element array

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" set 'single=["only"]'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/arrays.txt" get "single"
   [
       "only"
   ]

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_5_5`` in the FAE test suite.
