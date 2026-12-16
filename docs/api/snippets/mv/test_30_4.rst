The metadata of every tracked path below the directory goes with it

.. code-block:: console

   $ fae batch/a.dat set 'n=1'

.. code-block:: console

   $ fae batch/deep/b.dat set 'n=2'

.. code-block:: console

   $ fae batch mv finished

.. code-block:: console

   $ fae finished/a.dat get n
   1

.. code-block:: console

   $ fae finished/deep/b.dat get n
   2
