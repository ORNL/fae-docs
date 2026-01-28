.. _example_set_get_test_test_31_5:

Example: Conditional update via pipe
------------------------------------

Update value only if condition is met

**Command:**

.. code-block:: bash

   $ get | jq 'if count < threshold then count+1' | set
   Conditional update worked

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_31_5`` in the FAE test suite.
