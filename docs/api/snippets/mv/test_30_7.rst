The moved file's metadata replaces the destination's: the note key is gone

.. code-block:: console

   $ fae results.csv set 'run=1'

.. code-block:: console

   $ fae results.csv set 'note="first try"'

.. code-block:: console

   $ fae new.csv set 'run=2'

.. code-block:: console

   $ fae new.csv mv -f results.csv

.. code-block:: console

   $ fae results.csv get
   {
       "run": 2
   }
