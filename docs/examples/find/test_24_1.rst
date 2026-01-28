.. _example_find_test_dir_test_24_1:

Example: Chinese string equality
--------------------------------

Find file by Chinese string value

**Find files:**

.. code-block:: bash

   $ fae utf8_test_dir/*.txt find 'title=="中文标题"'
   utf8_test_dir/chinese.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_24_1`` in the FAE test suite.
