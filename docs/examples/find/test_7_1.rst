.. _example_find_test_dir_test_7_1:

Example: Wildcard \*.txt
------------------------

Shell glob \*.txt expands to only .txt files before fae receives arguments

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'category=="fruit"'
   file1.txt
   file2.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_7_1`` in the FAE test suite.
