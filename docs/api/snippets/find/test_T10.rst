Find must translate a missing repository instead of leaking MetadataPathMapException.

.. code-block:: console

   $ cd '<find-outside>' && FAE_DAEMON_AUTOSTART=0 fae ./outside.txt find 'foo == 1'
   Exit code: 1
   ERROR Path './outside.txt' does not appear to be in a fae repo. Please run 'fae init' first, or cd into a directory that is a fae repo.
   Known repos are:
     find_test_dir
   failed cleanly without a Python traceback
