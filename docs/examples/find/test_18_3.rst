.. _example_find_test_dir_test_18_3:

Example: Deleted files metadata persists
----------------------------------------

Metadata remains findable after files are deleted (no fae rm called)

**Find files:**

.. code-block:: bash

   $ fae "persist_test_dir" -r find 'project=="alpha"'
   persist_test_dir/doc1.txt
   persist_test_dir/doc3.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_18_3`` in the FAE test suite.
