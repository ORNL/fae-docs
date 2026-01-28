.. _example_find_test_dir_test_18_4:

Example: All deleted findable
-----------------------------

All deleted files' metadata remains in .fae directory

**Find files:**

.. code-block:: bash

   $ fae "persist_test_dir" -r find 'project=="alpha" or project=="beta"'
   persist_test_dir/doc1.txt
   persist_test_dir/doc2.txt
   persist_test_dir/doc3.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_18_4`` in the FAE test suite.
