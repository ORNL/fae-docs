.. _example_find_test_dir_test_24_3:

Example: Japanese string equality
---------------------------------

Find file by Japanese string value

**Find files:**

.. code-block:: bash

   $ fae utf8_test_dir/*.txt find 'title=="日本語タイトル"'
   utf8_test_dir/japanese.txt
   Output matched expected

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_24_3`` in the FAE test suite.
