Pipe JSON containing Unicode characters

.. code-block:: bash

   $ echo '{"greeting": "こんにちは"...}' | fae "pipe_special.txt" set
   Unicode piped correctly
