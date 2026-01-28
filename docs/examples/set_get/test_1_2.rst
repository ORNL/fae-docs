.. _example_set_get_test_test_1_2:

Example: String with spaces
---------------------------

Set and retrieve a string containing spaces

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set description = "a red delicious apple" 

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "description"
   "a red delicious apple"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_2`` in the FAE test suite.
