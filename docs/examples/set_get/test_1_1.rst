.. _example_set_get_test_test_1_1:

Example: Simple string assignment
---------------------------------

Set and retrieve a simple string value

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set name = "apple" 

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "name"
   "apple"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_1`` in the FAE test suite.
