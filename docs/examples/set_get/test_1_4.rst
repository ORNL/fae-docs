.. _example_set_get_test_test_1_4:

Example: String with special characters
---------------------------------------

Set and retrieve a string with special characters

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'special="hello! @#$%^&*()"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "special"
   "hello! @#$%^&*()"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_4`` in the FAE test suite.
