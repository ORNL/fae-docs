Use 'or' to match either condition: name=apple OR name=banana

.. code-block:: bash

   $ fae *.txt *.json find 'name=="apple" or name=="banana"'
   file1.txt
   file2.txt
