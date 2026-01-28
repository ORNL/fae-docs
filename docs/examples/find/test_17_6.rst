.. _example_find_test_dir_test_17_6:

Example: Multiple bindings x and y
----------------------------------

Different variable names [x] and [y] bind to different elements

**Find files:**

.. code-block:: bash

   $ fae /home/cloud/fae_test_suite/tests/find_test_dir/*.txt find 'teams[x].name=="Alpha" and teams[y].name=="Beta"'
   file1.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_17_6`` in the FAE test suite.
