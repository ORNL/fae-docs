.. _example_set_get_test_test_27_4:

Example: Pipe large JSON array
------------------------------

Pipe JSON with 100-element array

**Command:**

.. code-block:: bash

   $ echo '{"large": [1..100]}' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_large.txt" set
   Large array piped and accessible

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_27_4`` in the FAE test suite.
