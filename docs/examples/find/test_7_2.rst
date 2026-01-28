.. _example_find_test_dir_test_7_2:

Example: Wildcard \*.json
-------------------------

Search only JSON files using glob pattern

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.json find 'category=="vegetable"'
   file3.json
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_7_2`` in the FAE test suite.
