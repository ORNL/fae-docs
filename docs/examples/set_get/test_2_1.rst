.. _example_set_get_test_test_2_1:

Example: Integer value
----------------------

Set and retrieve a positive integer

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" set 'count=42'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/numbers.txt" get "count"
   42

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_2_1`` in the FAE test suite.
