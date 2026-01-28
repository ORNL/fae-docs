.. _example_find_test_dir_test_10_2:

Example: Invalid query syntax
-----------------------------

Malformed query syntax should fail gracefully

**Find files:**

.. code-block:: bash

   $ fae '/home/cloud/fae_test_suite/tests/find_test_dir/file1.txt' find 'invalid query >>>'
   (Command failed as expected)
   Command failed as expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_10_2`` in the FAE test suite.
