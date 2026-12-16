new.csv has no metadata, so results.csv keeps the metadata of its old contents

.. code-block:: console

   $ fae results.csv set 'run=1'

.. code-block:: console

   $ fae new.csv mv -f results.csv; echo "exit=$?"
   WARNING new.csv has no metadata, so results.csv keeps the metadata it had, which may not describe its new contents. `fae results.csv rm` removes it.
   exit=0

.. code-block:: console

   $ fae results.csv get
   {
       "run": 1
   }
