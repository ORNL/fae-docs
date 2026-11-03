A damaged shard is a refusal, not a crash

.. code-block:: console

   $ cd 'repo' && fae ./a.txt edit; echo "exit=$?"
   ERROR Unable to read fae records from .fae/metadata/user/00000000.json
       malformed JSON at line 8, column 47: Expecting property name enclosed in double quotes
           7 |     },
           8 |     "c038cd7d-546a-4c8e-b1a7-37ae252abdad": { oops
             |                                               ^
       likely in: b.txt
   exit=1
