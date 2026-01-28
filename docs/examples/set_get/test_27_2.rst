.. _example_set_get_test_test_27_2:

Example: Pipe escaped content
-----------------------------

Pipe JSON with escaped characters

**Command:**

.. code-block:: bash

   $ echo '{"path": "/usr/local/bin"...}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_escaped.txt" set
   Escaped content piped correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_27_2`` in the FAE test suite.
