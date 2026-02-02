Use dots in key name (requires bracket notation)

.. code-block:: bash

   $ fae "special_keys.txt" set '{ "dotted.key": "value" }'

.. code-block:: bash

   $ fae "special_keys.txt" get
   {
       "first_name": "John",
       "last-name": "Doe",
       "123key": "value",
       "dotted.key": "value"
   }
   Output contains expected substring
