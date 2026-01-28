.. _example_find_test_dir_test_19_1:

Example: Initial orphan find
----------------------------

Verify initial metadata is findable

**Find files:**

.. code-block:: bash

   $ fae orphan_test_dir/*.txt find 'type=="temporary"'
   orphan_test_dir/temp1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_19_1`` in the FAE test suite.
