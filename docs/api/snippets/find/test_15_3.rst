All files match when condition is broad enough

.. code-block:: bash

   $ fae *.txt *.json find 'people[].age>0'
   file1.txt
   file2.txt
   file3.json
