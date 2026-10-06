A non-string UUID must produce a schema diagnostic rather than TypeError.

.. code-block:: console

   $ cd 'case-bad-uuid-type' && FAE_DAEMON_AUTOSTART=0 fae ./input.txt get
   Exit code: 1
   ERROR case-bad-uuid-type/.fae/mapping/0000.json: the file index maps 'input.txt' to a JSON int, expected an id string
   failed cleanly without a Python traceback
