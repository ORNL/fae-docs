.. _example_set_get_test_test_26_1:

Example: Pipe through jq transformation
---------------------------------------

Transform data with jq calculations

**Command:**

.. code-block:: bash

   $ echo '{...}' | jq '{sum: (.a + .b + .c)}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_chain.txt" set
   jq sum calculation correct

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_26_1`` in the FAE test suite.
