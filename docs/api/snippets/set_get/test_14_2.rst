Set string containing tab character

.. code-block:: bash

   $ fae "whitespace.txt" set 'tabbed="hello\tworld"'

.. code-block:: bash

   $ fae "whitespace.txt" get "tabbed"
   "hello\tworld"
   Output contains expected substring
