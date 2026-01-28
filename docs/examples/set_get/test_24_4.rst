.. _example_set_get_test_test_24_4:

Example: Pipe with shell variables
----------------------------------

Pipe JSON containing shell variable expansion

**Command:**

.. code-block:: bash

   $ echo "{\"dynamic\": \"$myvar\"}" | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_variables.txt" set
   Variable expansion worked

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_24_4`` in the FAE test suite.
