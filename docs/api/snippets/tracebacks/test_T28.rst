A special file in a plugin package must not leak shutil.SpecialFileError.

.. code-block:: console

   $ cd 'plugins' && fae plugin install 'special-file-plugin'
   Exit code: 1
   ERROR special_file could not be copied into the repository; nothing was installed.
     special-file-plugin/not-copyable.sock: [Errno 6] No such device or address: 'special-file-plugin/not-copyable.sock'
   failed cleanly without a Python traceback
