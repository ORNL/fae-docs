Update existing nested value

.. code-block:: bash

   $ fae "nested.txt" set 'user.name="Bob"'

.. code-block:: bash

   $ fae "nested.txt" get "user.name"
   "Bob"
