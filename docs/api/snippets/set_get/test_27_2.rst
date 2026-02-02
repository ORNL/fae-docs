Pipe JSON with escaped characters

.. code-block:: bash

   $ echo '{"path": "/usr/local/bin"...}' | fae "pipe_escaped.txt" set
   Escaped content piped correctly
