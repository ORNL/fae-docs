.. _example_set_get_test_test_3_4:

Example: Boolean False (capitalized)
------------------------------------

Set boolean with capitalized False

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'disabled=False'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "disabled"
   false

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_4`` in the FAE test suite.
