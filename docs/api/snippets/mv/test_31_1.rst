A daemon is running for another state directory; the metadata is stored all the same

.. code-block:: console

   $ fae data.csv set 'run=1'; echo "exit=$?"
   WARNING unable to ensure fae daemon is running: a fae daemon is already running against a different global state directory:
     pid 12345: <other-state>/.fae-global
   Set FAE_GLOBAL_STATE_ROOT=<other-state> to use that daemon, or run `fae daemon restart` to replace it -- repositories registered under <other-state>/.fae-global will no longer be watched after the replacement.
   exit=0
