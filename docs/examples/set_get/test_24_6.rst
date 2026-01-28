.. _example_set_get_test_test_24_6:

Example: Pipe array data
------------------------

Pipe JSON with array and access element

**Command:**

.. code-block:: bash

   $ echo '{"items": [1, 2, 3, 4, 5]}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_array.txt" set
   Piped array accessible

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_24_6`` in the FAE test suite.
