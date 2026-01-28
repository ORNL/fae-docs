.. _example_set_get_test_test_2_5:

Example: Negative float
-----------------------

Set and retrieve a negative float

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'loss=-123.45'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "loss"
   -123.45

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_2_5`` in the FAE test suite.
