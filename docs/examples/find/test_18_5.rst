.. _example_find_test_dir_test_18_5:

Example: Complex query deleted
------------------------------

Complex queries work on orphaned metadata

**Find files:**

.. code-block:: bash

   $ fae "persist_test_dir" -r find 'project=="alpha" and priority>1'
   persist_test_dir/doc3.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_18_5`` in the FAE test suite.
