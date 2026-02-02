Pipe JSON with 100-element array

.. code-block:: bash

   $ echo '{"large": [1..100]}' | fae "pipe_large.txt" set
   Large array piped and accessible
