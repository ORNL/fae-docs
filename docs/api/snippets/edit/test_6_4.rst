fae - edit is a usage error, exit 2, and no editor is opened

.. code-block:: console

   $ printf 'a.txt\n' | EDITOR=plain-editor fae - edit 2>&1; echo "exit=$?"
   usage: fae [-h] [--recursive] path <action> ...
   fae: error: argument <action>: invalid choice: '-' (choose from 'set', 'get', 'rm', 'edit', 'find', 'ingest')
   exit=2
