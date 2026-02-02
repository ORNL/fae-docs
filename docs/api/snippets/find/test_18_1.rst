Verify metadata is findable with files present

.. code-block:: bash

   $ fae persist_test_dir/*.txt find 'project=="alpha"'
   persist_test_dir/doc1.txt
   persist_test_dir/doc3.txt
