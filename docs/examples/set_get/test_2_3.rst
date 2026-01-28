.. _example_set_get_test_test_2_3:

Example: Zero value
-------------------

Set and retrieve zero

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'zero=0'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "zero"
   0

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_2_3`` in the FAE test suite.
