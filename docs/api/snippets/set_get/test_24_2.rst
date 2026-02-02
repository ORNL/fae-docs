Pipe nested JSON object via stdin

.. code-block:: bash

   $ echo '{"user": {"name": "Alice"...}}' | fae "pipe_complex.txt" set
   Complex piped JSON set correctly
