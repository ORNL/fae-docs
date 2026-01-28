.. _example_find_test_dir_test_1_3:

Example: String equality no match
---------------------------------

Search for non-existent name returns empty result

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'name=="nonexistent"'
   (Expected: empty)
   Correctly returned empty

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_3`` in the FAE test suite.
