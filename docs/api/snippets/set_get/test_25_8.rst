Copy metadata from one file to another via pipe

.. code-block:: bash

   $ fae "pipe_output.txt" get | fae "pipe_chain_dest.txt" set
   Metadata copied via pipe
