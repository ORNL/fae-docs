.. _example_set_get_test_test_26_6:

Example: Extract and reformat via pipe
--------------------------------------

Restructure data using jq

**Command:**

.. code-block:: bash

   $ get person | jq '{fullName: ...}' | set
   Data reformatted correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_26_6`` in the FAE test suite.
