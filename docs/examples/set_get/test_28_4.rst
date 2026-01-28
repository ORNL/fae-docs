.. _example_set_get_test_test_28_4:

Example: Pipe get from empty metadata
-------------------------------------

Pipe output from file with no metadata

**Get metadata:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_no_meta.txt" get 2>&1 | cat
   Info test - output:

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_28_4`` in the FAE test suite.
