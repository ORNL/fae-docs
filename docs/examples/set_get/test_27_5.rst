.. _example_set_get_test_test_27_5:

Example: Pipe with shell special chars
--------------------------------------

Pipe JSON containing shell metacharacters

**Command:**

.. code-block:: bash

   $ echo '{"special": "test $VAR..."}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_shell_chars.txt" set
   Shell chars preserved

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_27_5`` in the FAE test suite.
