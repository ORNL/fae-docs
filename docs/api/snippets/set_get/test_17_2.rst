Set JSON with single-quoted string values

.. code-block:: bash

   $ fae "json_formats.txt" set "{ flavor: 'vanilla' }"

.. code-block:: bash

   $ fae "json_formats.txt" get "flavor"
   "vanilla"
