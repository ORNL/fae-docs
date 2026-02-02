Transform JSON with jq before piping to set

.. code-block:: bash

   $ echo '{...}' | jq '{transformed: .original}' | fae "pipe_from_jq.txt" set
   jq transformation piped correctly
