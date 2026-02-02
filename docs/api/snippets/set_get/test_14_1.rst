Preserve spaces in string values

.. code-block:: bash

   $ fae "whitespace.txt" set 'padded="  spaces  "'

.. code-block:: bash

   $ fae "whitespace.txt" get "padded"
   "  spaces  "
