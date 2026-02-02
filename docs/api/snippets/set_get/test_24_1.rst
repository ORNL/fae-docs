Pipe JSON object via stdin to set command

.. code-block:: bash

   $ echo '{"piped": "value"}' | fae "pipe_input.txt" set
   Piped JSON set correctly
