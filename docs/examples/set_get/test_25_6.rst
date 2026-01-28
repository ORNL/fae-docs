.. _example_set_get_test_test_25_6:

Example: Pipe get to sed
------------------------

Transform get output with sed

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "name" | sed 's/test/modified/'
   sed transformation worked

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_6`` in the FAE test suite.
