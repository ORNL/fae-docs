Pipe get output through grep for searching

.. code-block:: bash

   $ fae "pipe_output.txt" get | grep -o '"name"'
   grep found pattern in get output
