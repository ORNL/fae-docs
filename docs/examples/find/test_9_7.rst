.. _example_find_test_dir_test_9_7:

Example: Single file no match
-----------------------------

Search single explicit file that doesn't match returns empty

**Find files:**

.. code-block:: bash

   $ fae "file1.txt" find 'name=="banana"'
   (Expected: empty)
   Correctly returned empty

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_9_7`` in the FAE test suite.
