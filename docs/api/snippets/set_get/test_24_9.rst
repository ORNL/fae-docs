Pipe JSON containing command output

.. code-block:: bash

   $ echo "{\"hostname\": \"$(hostname)\"}" | fae "pipe_cmd_sub.txt" set
   Command substitution worked
