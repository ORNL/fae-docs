Append new object to array

.. code-block:: bash

   $ fae "objects_in_arrays.txt" set 'people[2]={"name": "Charlie", "age": 35}'

.. code-block:: bash

   $ fae "objects_in_arrays.txt" get "people[2].name"
   "Charlie"
