.. _example_find_test_dir_test_6_4:

Example: Recursive with nested key
----------------------------------

Recursive search using nested object property

**Find files:**

.. code-block:: bash

   $ fae "/home/cloud/fae_test_suite/tests/find_test_dir" -r find 'details.color=="purple"'
   subdir1/nested/file5.txt
   subdir2/file6.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_6_4`` in the FAE test suite.
