Set and retrieve an array of strings

.. code-block:: bash

   $ fae "arrays.txt" set 'colors=["red", "green", "blue"]'

.. code-block:: bash

   $ fae "arrays.txt" get "colors"
   [
       "red",
       "green",
       "blue"
   ]
