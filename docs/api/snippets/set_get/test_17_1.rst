Set JSON with unquoted keys (relaxed format)

.. code-block:: bash

   $ fae "json_formats.txt" set '{ name: "test", value: 42 }'

.. code-block:: bash

   $ fae "json_formats.txt" get "name"
   "test"
