.. _example_set_get_test_test_27_3:

Example: Pipe content with newlines
-----------------------------------

Pipe JSON string containing newline escapes

**Command:**

.. code-block:: bash

   $ echo '{"multiline": "line1\nline2\nline3"}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_newlines.txt" set
   Newline content piped correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_27_3`` in the FAE test suite.
