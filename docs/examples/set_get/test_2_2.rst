.. _example_set_get_test_test_2_2:

Example: Negative integer
-------------------------

Set and retrieve a negative integer

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'temperature=-10'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "temperature"
   -10

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_2_2`` in the FAE test suite.
