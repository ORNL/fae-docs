Name the other state directory to stop its daemon

.. code-block:: console

   $ FAE_GLOBAL_STATE_ROOT=<other-state> fae daemon stop
   Daemon stopped.

.. code-block:: console

   $ fae daemon start; echo "exit=$?"
   Daemon started (v4.0.0).
   exit=0
