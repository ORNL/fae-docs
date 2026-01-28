.. _example_find_test_dir_test_18_8:

Example: Updated metadata
-------------------------

Metadata can be updated after file recreation

**Find files:**

.. code-block:: bash

   $ fae "persist_test_dir/doc1.txt" find 'status=="archived"'
   persist_test_dir/doc1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_18_8`` in the FAE test suite.
