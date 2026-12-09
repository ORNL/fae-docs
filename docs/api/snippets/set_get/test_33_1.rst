.. code-block:: console

   $ fae "bracket_notation.txt" set 'people=[{"name": "bob"}]'

.. code-block:: console

   $ fae "bracket_notation.txt" get .people.name; echo "exit=$?"
   exit=3
