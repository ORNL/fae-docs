Add element to array at new index

.. code-block:: bash

   $ fae "array_index.txt" set 'items[5]="f"'

.. code-block:: bash

   $ fae "array_index.txt" get "items"
   [
       "a",
       "B",
       "c",
       "d",
       "e",
       "f"
   ]
