Retrieve complete nested object hierarchy

.. code-block:: bash

   $ fae "nested.txt" get "a"
   {
       "b": {
           "c": {
               "d": {
                   "e": {
                       "f": "deep"
                   }
               }
           }
       }
   }
