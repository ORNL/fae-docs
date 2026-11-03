Writing into a damaged shard is refused with a diagnostic, not a traceback

.. code-block:: console

   $ cd 'case-set' && fae ./a.txt set 'y=2'; echo "exit=$?"
   ERROR Failed to deserialize user metadata, malformed json likely, in .fae/metadata/user/00000000.json: Expecting property name enclosed in double quotes: line 8 column 47 (char 166)
       malformed JSON at line 8, column 47: Expecting property name enclosed in double quotes
           7 |     },
           8 |     "57d0d96c-7982-43d1-b8d5-f7fd45a8c786": { oops
             |                                               ^
       likely in: b.txt
   exit=1
