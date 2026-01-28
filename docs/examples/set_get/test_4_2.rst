.. _example_set_get_test_test_4_2:

Example: None value (Python style)
----------------------------------

Set None value (converts to null)

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" set 'none=None'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/nulls.txt" get "none"
   null

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_4_2`` in the FAE test suite.
