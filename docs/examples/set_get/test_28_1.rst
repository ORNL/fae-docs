.. _example_set_get_test_test_28_1:

Example: Pipe invalid JSON
--------------------------

Attempt to pipe invalid JSON to set

**Set metadata:**

.. code-block:: bash

   $ echo 'not valid json {{{' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_errors.txt" set 2>&1
   Unrecognized assignment syntax, missing ':' or '=' followed by value in not valid json {{{
   Info test - output: Unrecognized assignment syntax, missing ':' or '=' followed by value in not valid json {{{

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_28_1`` in the FAE test suite.
