.. _example_set_get_test_test_25_1:

Example: Pipe get to jq
-----------------------

Pipe get output through jq for processing

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get | jq -r '.name'
   jq processed get output correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_1`` in the FAE test suite.
