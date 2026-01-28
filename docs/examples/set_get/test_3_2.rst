.. _example_set_get_test_test_3_2:

Example: Boolean false
----------------------

Set and retrieve boolean false

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" set 'deleted=false'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/booleans.txt" get "deleted"
   false

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_2`` in the FAE test suite.
