.. _example_find_test_dir_test_18_9:

Example: Old value overwritten
------------------------------

Old metadata value no longer matches after update

**Find files:**

.. code-block:: bash

   $ fae "persist_test_dir/doc1.txt" find 'status=="active"'
   (Expected: empty)
   Correctly returned empty

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_18_9`` in the FAE test suite.
