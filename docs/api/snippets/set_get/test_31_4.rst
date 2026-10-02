Transform metadata to CSV via jq

.. code-block:: console

   $ fae pipe_export.txt get | jq -r 'to_entries | .[] | "\(.key),\(.value)"'
   CSV export successful
