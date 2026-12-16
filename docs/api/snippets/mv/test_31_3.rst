The other daemon is stopped, and one is started for this state directory

.. code-block:: console

   $ fae daemon restart; echo "exit=$?"
   WARNING stopping fae daemon (pid 12345) serving state root <other-state>/.fae-global; repositories registered there are no longer watched.
   Daemon started (v4.0.0).
   exit=0
