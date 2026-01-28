.. _example_set_get_test_test_25_7:

Example: Pipe get to awk
------------------------

Process get numeric output with awk

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "number" | awk '{print $1 * 2}'
   awk calculation correct

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_7`` in the FAE test suite.
