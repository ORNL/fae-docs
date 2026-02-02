Set and retrieve nested arrays

.. code-block:: bash

   $ fae "arrays.txt" set 'nested=[[1, 2], [3, 4], [5, 6]]'

.. code-block:: bash

   $ fae "arrays.txt" get "nested"
   [
       [
           1,
           2
       ],
       [
           3,
           4
       ],
       [
           5,
           6
       ]
   ]
