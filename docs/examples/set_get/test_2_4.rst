.. _example_set_get_test_test_2_4:

Example: Float value
--------------------

Set and retrieve a floating point number

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'price=19.99'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "price"
   19.99

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_2_4`` in the FAE test suite.
