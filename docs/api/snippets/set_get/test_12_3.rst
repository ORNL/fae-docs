Use number at start of key name (requires quotes)

.. code-block:: bash

   $ fae "special_keys.txt" set '{ "123key": "value" }'

.. code-block:: bash

   $ fae "special_keys.txt" get
   {
       "first_name": "John",
       "last-name": "Doe",
       "123key": "value"
   }
   Output contains expected substring
