Create nested object structure using dot notation

.. code-block:: bash

   $ fae "nested.txt" set 'user.name="Alice"'

.. code-block:: bash

   $ fae "nested.txt" get "user.name"
   "Alice"
