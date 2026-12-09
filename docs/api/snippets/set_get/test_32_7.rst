.. code-block:: console

   $ fae "slash_keys.txt" set .numbers.20="x"; echo "exit=$?"
   ERROR Invalid query syntax pattern: '.numbers.20' naked numeric values in dot key notation are unsupported.
   exit=1
