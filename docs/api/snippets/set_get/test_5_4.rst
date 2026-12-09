.. code-block:: console

   $ fae "arrays.txt" set 'mixed=["text", 42, true, null]'

.. code-block:: console

   $ fae "arrays.txt" get "mixed"
   [
       "text",
       42,
       true,
       null
   ]
