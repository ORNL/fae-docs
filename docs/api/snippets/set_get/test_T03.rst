An outside path must be rejected without leaking GetException.

.. code-block:: console

   $ cd 'set_get_test' && FAE_DAEMON_AUTOSTART=0 fae 'set_get_test-outside/outside.txt' get
   Exit code: 1
   ERROR File is not in a fae repo set_get_test-outside/outside.txt
   failed cleanly without a Python traceback
