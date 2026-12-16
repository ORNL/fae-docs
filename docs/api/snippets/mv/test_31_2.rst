The message names the daemon that is running and its state directory

.. code-block:: console

   $ fae daemon start; echo "exit=$?"
   ERROR a fae daemon is already running against a different global state directory:
     pid 12345: <other-state>/.fae-global
   Set FAE_GLOBAL_STATE_ROOT=<other-state> to use that daemon, or run `fae daemon restart` to replace it -- repositories registered under <other-state>/.fae-global will no longer be watched after the replacement.
   exit=1
