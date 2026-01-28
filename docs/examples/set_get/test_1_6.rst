.. _example_set_get_test_test_1_6:

Example: Overwrite existing value
---------------------------------

Overwrite an existing string value with a new value

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'name="banana"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "name"
   "banana"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_6`` in the FAE test suite.
