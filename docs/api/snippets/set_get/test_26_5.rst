Use jq to filter array elements

.. code-block:: bash

   $ get numbers | jq '[.[] | select(. > 5)]' | set filtered
   Array filtered correctly
