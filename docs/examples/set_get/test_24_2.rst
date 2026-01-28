.. _example_set_get_test_test_24_2:

Example: Pipe complex JSON to set
---------------------------------

Pipe nested JSON object via stdin

**Command:**

.. code-block:: bash

   $ echo '{"user": {"name": "Alice"...}}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_complex.txt" set
   Complex piped JSON set correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_24_2`` in the FAE test suite.
