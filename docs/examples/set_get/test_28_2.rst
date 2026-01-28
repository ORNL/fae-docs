.. _example_set_get_test_test_28_2:

Example: Pipe empty input
-------------------------

Pipe empty string to set (should handle gracefully)

**Set metadata:**

.. code-block:: bash

   $ echo '' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt" set 2>/dev/null; fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt" get "existing" 2>/dev/null
   Metadata arguments are missing.
   fae /home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt set <metadata_args>
   "data"
   Info test - output: Metadata arguments are missing.
   fae /home/cloud/fae_test_suite/tests/set_get_test/pipe_empty_input.txt set <metadata_args>
   "data"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_28_2`` in the FAE test suite.
