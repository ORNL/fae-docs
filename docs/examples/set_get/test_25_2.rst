.. _example_set_get_test_test_25_2:

Example: Pipe get to grep
-------------------------

Pipe get output through grep for searching

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get | grep -o '"name"'
   grep found pattern in get output

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_2`` in the FAE test suite.
