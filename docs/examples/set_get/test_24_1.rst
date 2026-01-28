.. _example_set_get_test_test_24_1:

Example: Pipe simple JSON to set
--------------------------------

Pipe JSON object via stdin to set command

**Command:**

.. code-block:: bash

   $ echo '{"piped": "value"}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_input.txt" set
   Piped JSON set correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_24_1`` in the FAE test suite.
