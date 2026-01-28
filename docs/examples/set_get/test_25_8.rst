.. _example_set_get_test_test_25_8:

Example: Chain get to another set
---------------------------------

Copy metadata from one file to another via pipe

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_chain_dest.txt" set
   Metadata copied via pipe

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_25_8`` in the FAE test suite.
