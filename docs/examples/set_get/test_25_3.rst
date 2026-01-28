.. _example_set_get_test_test_25_3:

Example: Pipe get to wc
-----------------------

Pipe get output through wc for counting

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "long_text" | tr -d '"' | wc -c
   wc counted characters correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_3`` in the FAE test suite.
