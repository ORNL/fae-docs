Set and retrieve an array with mixed types

.. code-block:: bash

   $ fae "arrays.txt" set 'mixed=["text", 42, true, null]'

.. code-block:: bash

   $ fae "arrays.txt" get "mixed"
   [
       "text",
       42,
       true,
       null
   ]
