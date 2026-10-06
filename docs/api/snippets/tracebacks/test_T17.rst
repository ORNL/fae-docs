Status must validate mapping shape before attempting dictionary operations.

.. code-block:: console

   $ cd 'mapping-shape' && fae status
   Exit code: 1
   ERROR This repository's file index could not be read: mapping-shape/.fae/mapping/0000.json: the file index is a JSON str, expected an object mapping paths to ids
     mapping-shape/.fae/mapping
     Everything above is accurate; the metadata section needs
     this file. It changed while this command was running.
   Repository
       mapping-shape
   Sharing
       declared   private
       effective  you only           in sync
   Daemon Service Health (<host>)
       [33mSTOPPED[0m
   failed cleanly without a Python traceback
