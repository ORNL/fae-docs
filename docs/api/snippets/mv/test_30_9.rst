The new path has no metadata; fae status reports the old one as orphaned, and where the file may have gone

.. code-block:: console

   $ fae data.csv set 'author="Jane"'

.. code-block:: console

   $ mv data.csv results/data.csv

.. code-block:: console

   $ fae results/data.csv get author; echo "exit=$?"
   exit=3

.. code-block:: console

   $ fae status
   Repository
       run7
   Sharing
       declared   unshared
       effective  you only           in sync
   Daemon Service Health (<host>)
       STOPPED
   Metadata
       1 tracked, 0 present, 1 orphaned
   Cache
       absent — run `fae cache build` to create it
   Orphaned Metadata Detected
       data.csv
           possible move:  results/data.csv  (identical content)
