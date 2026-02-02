Pipe formatted multiline JSON

.. code-block:: bash

   $ cat << 'EOF' | fae "pipe_multiline.txt" set
   Multiline JSON parsed correctly
