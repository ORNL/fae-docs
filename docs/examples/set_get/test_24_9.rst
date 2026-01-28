.. _example_set_get_test_test_24_9:

Example: Pipe with command substitution
---------------------------------------

Pipe JSON containing command output

**Command:**

.. code-block:: bash

   $ echo "{\"hostname\": \"$(hostname)\"}" | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_cmd_sub.txt" set
   Command substitution worked

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_24_9`` in the FAE test suite.
