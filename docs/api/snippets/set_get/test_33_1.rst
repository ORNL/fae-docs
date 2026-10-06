With people=[{"name": "bob"}], 'get .people.name' returns nothing because 'people' is an array and no bracket index was given

.. code-block:: console

   $ fae "bracket_notation.txt" set 'people=[{"name": "bob"}]'

.. code-block:: console

   $ fae "bracket_notation.txt" get .people.name
   Nothing returned (empty or null)
