AND with broader conditions returns multiple files

.. code-block:: bash

   $ fae *.txt *.json find 'category=="fruit" and price>=5'
   file1.txt
   file2.txt
