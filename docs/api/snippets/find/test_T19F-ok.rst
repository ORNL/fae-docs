Run, expecting exit code 0

.. code-block:: console

   $ cd 'find_test_dir' && FAE_DAEMON_AUTOSTART=0 fae ./file1.txt find 'name == "apple"' 2>/dev/null
   (exit code 0)
   T19F-ok A healthy search still exits 0
