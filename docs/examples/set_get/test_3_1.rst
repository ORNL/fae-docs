.. _example_set_get_test_test_3_1:

Example: Boolean true
---------------------

Set and retrieve boolean true

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'active=true'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "active"
   true

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_1`` in the FAE test suite.
