.. _example_set_get_test_test_8_5:

Example: Overwrite nested value
-------------------------------

Update existing nested value

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'user.name="Bob"'

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "user.name"
   "Bob"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_8_5`` in the FAE test suite.
