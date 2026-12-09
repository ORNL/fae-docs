.. code-block:: console

   $ echo '{...}' | jq '{transformed: .original}' | fae "pipe_from_jq.txt" set
