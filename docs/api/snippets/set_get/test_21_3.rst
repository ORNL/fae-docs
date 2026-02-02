Verify quoted string stays as string even if numeric-looking

.. code-block:: bash

   $ fae "types.txt" set 'zip="00123"'

.. code-block:: bash

   $ fae "types.txt" get "zip"
   "00123"
