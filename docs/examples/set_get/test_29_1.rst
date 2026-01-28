.. _example_set_get_test_test_29_1:

Example: Process substitution input
-----------------------------------

Use process substitution for input

**Set metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_proc_sub.txt" set < <(echo '{...}')
   Process substitution worked

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_29_1`` in the FAE test suite.
