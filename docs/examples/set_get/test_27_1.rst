.. _example_set_get_test_test_27_1:

Example: Pipe unicode content
-----------------------------

Pipe JSON containing Unicode characters

**Command:**

.. code-block:: bash

   $ echo '{"greeting": "こんにちは"...}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_special.txt" set
   Unicode piped correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_27_1`` in the FAE test suite.
