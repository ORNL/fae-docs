Get, transform, and set back to same file

.. code-block:: bash

   $ fae get | jq '.value *= 2' | fae set
   Round-trip doubled value correctly
