.. _example_set_get_test_test_26_4:

Example: Merge two files via pipe
---------------------------------

Combine metadata from two files into one

**Set metadata:**

.. code-block:: bash

   $ jq -s '.[0] * .[1]' <(get file1) <(get file2) | set file3
   Files merged correctly

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_26_4`` in the FAE test suite.
