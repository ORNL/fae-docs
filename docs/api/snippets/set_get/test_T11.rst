Malformed colon syntax must be translated to a concise parse error.

.. code-block:: console

   $ cd 'case-set-parser' && FAE_DAEMON_AUTOSTART=0 fae ./input.txt set 'foo:'
   Exit code: 1
   ERROR ERROR - looks like a missing value: {"foo": }
   failed cleanly without a Python traceback
