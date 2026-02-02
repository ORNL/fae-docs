Pipe array from get through jq to access element

.. code-block:: bash

   $ fae "pipe_output.txt" get "tags" | jq -r '.[1]'
   Array element accessed via jq
