Transform get output with sed

.. code-block:: bash

   $ fae "pipe_output.txt" get "name" | sed 's/test/modified/'
   sed transformation worked
