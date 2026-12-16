The files that find selects are moved together, in one command

.. code-block:: console

   $ fae . -r find 'status == "done"' | fae - mv finished/

.. code-block:: console

   $ ls finished
   a.h5
   c.h5

.. code-block:: console

   $ fae finished/a.h5 get status
   "done"
