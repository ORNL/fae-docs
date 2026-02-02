Set and retrieve mixed Unicode content

.. code-block:: bash

   $ fae "unicode.txt" set 'mixed="Hello 世界 🌍"'

.. code-block:: bash

   $ fae "unicode.txt" get "mixed"
   "Hello 世界 🌍"
