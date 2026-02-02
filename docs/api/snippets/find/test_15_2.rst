Multiple files can match when any element satisfies condition

.. code-block:: bash

   $ fae *.txt *.json find 'people[].age>20'
   file1.txt
   file2.txt
