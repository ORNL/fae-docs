.. code-block:: console

   $ chmod 640 f

.. code-block:: console

   $ fae f set 'run="x"'; echo "exit=$?"
   exit=0

.. code-block:: console

   $ fae f get run
   "x"
