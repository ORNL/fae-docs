Pipe JSON containing shell metacharacters

.. code-block:: bash

   $ echo '{"special": "test $VAR..."}' | fae "pipe_shell_chars.txt" set
   Shell chars preserved
