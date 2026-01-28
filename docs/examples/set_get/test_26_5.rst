.. _example_set_get_test_test_26_5:

Example: Filter array via pipe
------------------------------

Use jq to filter array elements

**Set metadata:**

.. code-block:: bash

   $ get numbers | jq '[.[] | select(. > 5)]' | set filtered
   Array filtered correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_26_5`` in the FAE test suite.
