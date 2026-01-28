.. _example_set_get_test_test_26_3:

Example: Round-trip transformation
----------------------------------

Get, transform, and set back to same file

**Get metadata:**

.. code-block:: bash

   $ fae get | jq '.value *= 2' | fae set
   Round-trip doubled value correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_26_3`` in the FAE test suite.
