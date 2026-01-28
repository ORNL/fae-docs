.. _example_find_test_dir_test_18_1:

Example: Initial persistence state
----------------------------------

Verify metadata is findable with files present

**Find files:**

.. code-block:: bash

   $ fae persist_test_dir/*.txt find 'project=="alpha"'
   persist_test_dir/doc1.txt
   persist_test_dir/doc3.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_18_1`` in the FAE test suite.
