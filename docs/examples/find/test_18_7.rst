.. _example_find_test_dir_test_18_7:

Example: Recreated files metadata
---------------------------------

Metadata still accessible after recreating files

**Find files:**

.. code-block:: bash

   $ fae persist_test_dir/*.txt find 'project=="alpha"'
   persist_test_dir/doc1.txt
   persist_test_dir/doc3.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_18_7`` in the FAE test suite.
