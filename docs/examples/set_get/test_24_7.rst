.. _example_set_get_test_test_24_7:

Example: Pipe from jq transformation
------------------------------------

Transform JSON with jq before piping to set

**Command:**

.. code-block:: bash

   $ echo '{...}' | jq '{transformed: .original}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_from_jq.txt" set
   jq transformation piped correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_24_7`` in the FAE test suite.
