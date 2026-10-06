Repository lookup from an unlinked cwd must not expose os.getcwd failure.

.. code-block:: console

   $ d=$(mktemp -d 'deleted-cwd-parent/cwd.XXXXXX') && cd "$d" && rmdir "$d" && fae status
   Exit code: 1
   ERROR The current working directory no longer exists.
     No such file or directory
     Something deleted the directory this shell is in.
     `cd` somewhere that exists and run the command again.
   failed cleanly without a Python traceback
