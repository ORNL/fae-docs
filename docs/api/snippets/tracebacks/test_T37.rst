Foreground daemon startup must report a missing registry without traceback.

.. code-block:: console

   $ FAE_GLOBAL_STATE_ROOT='daemon-missing-registry' fae-daemon
   Exit code: 1
   fae-daemon: not starting: a fae daemon is already running against a different global state directory:
     pid 2822255: ~/.fae-global
   Set FAE_GLOBAL_STATE_ROOT=~ to use that daemon, or run `fae daemon restart` to replace it -- repositories registered under ~/.fae-global will no longer be watched after the replacement.
   failed cleanly without a Python traceback
