Corrupt mapping JSON must be reported without leaking serializer internals.

.. code-block:: console

   $ cd 'case-corrupt-map' && FAE_DAEMON_AUTOSTART=0 fae ./input.txt get
   Exit code: 1
   ERROR Corrupt file encountered: case-corrupt-map/.fae/mapping/0000.json
       malformed JSON at line 1, column 2: Expecting property name enclosed in double quotes
           1 | {
             | ^
   failed cleanly without a Python traceback
