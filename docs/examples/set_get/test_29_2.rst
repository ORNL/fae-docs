.. _example_set_get_test_test_29_2:

Example: Process substitution for diff
--------------------------------------

Use process substitution to compare outputs

**Get metadata:**

.. code-block:: bash

   $ diff <(fae file1 get key) <(fae file2 get key)
   Diff detected difference

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_29_2`` in the FAE test suite.
