Pipe JSON containing shell variable expansion

.. code-block:: bash

   $ echo "{\"dynamic\": \"$myvar\"}" | fae "pipe_variables.txt" set
   Variable expansion worked
