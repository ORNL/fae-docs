Writing into a damaged shard is refused with a diagnostic, not a traceback

.. code-block:: console

   $ cd 'case-set' && fae ./a.txt set 'y=2'
   Exit code: 1
   ERROR Failed to deserialize user metadata, malformed json likely, in .fae/metadata/user/00000000.json: Expecting property name enclosed in double quotes at line 8, column 47
       malformed JSON at line 8, column 47: Expecting property name enclosed in double quotes
           7 |     },
           8 |     "39d47953-5e70-445f-9115-ed76cb0e2893": { oops
             |                                               ^
       likely in: b.txt
   failed cleanly without a Python traceback
