Set must report corrupt metadata without leaking MetadataJSONException.

.. code-block:: console

   $ cd 'case-corrupt-user-metadata' && FAE_DAEMON_AUTOSTART=0 fae ./input.txt set 'bar=2'
   Exit code: 1
   ERROR Failed to deserialize user metadata, malformed json likely, in .fae/metadata/user/00000000.json: Expecting property name enclosed in double quotes at line 1, column 2
       malformed JSON at line 1, column 2: Expecting property name enclosed in double quotes
           1 | {
             | ^
   failed cleanly without a Python traceback
