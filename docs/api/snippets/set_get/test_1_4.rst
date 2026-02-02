Set and retrieve a string with special characters

.. code-block:: bash

   $ fae "basic_strings.txt" set 'special="hello! @#$%^&*()"'

.. code-block:: bash

   $ fae "basic_strings.txt" get "special"
   "hello! @#$%^&*()"
