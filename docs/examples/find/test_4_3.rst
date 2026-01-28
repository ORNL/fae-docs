.. _example_find_test_dir_test_4_3:

Example: Array contains no match
--------------------------------

Search for value not in any array returns empty

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'tags[]=="sour"'
   (Expected: empty)
   Correctly returned empty

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_4_3`` in the FAE test suite.
