Completion parser selection must reject an invalid COMP\_POINT without traceback.

.. code-block:: console

   $ _ARGCOMPLETE=1 COMP_LINE='fae ' COMP_POINT=not-an-integer fae
   Exit code: 0
   status 
   cache 
   share 
   subrepo 
   init 
   setup 
   plugin 
   version 
   daemon 
   mapping 
   --help 
   --recursive 
   -h 
   -r 
   docs/
   run_all_tests.sh 
   test_01_action_tracebacks.sh 
   test_02_persisted_state_tracebacks.sh 
   test_03_plugin_tracebacks.sh 
   test_04_runtime_tracebacks.sh 
   test_05_daemon_tracebacks.sh 
   test_common.sh 
   traceback_test/
   completed without a Python traceback
