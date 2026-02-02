Attempting to remove a key that doesn't exist should fail

.. code-block:: console

   $ fae_rm_attr 'fruits.txt' '.nonexistent'
   Exit code: 1
   Traceback (most recent call last):
     File "/home/cloud/fae/bin/fae_exec.py", line 17, in <module>
       main()
     File "/home/cloud/fae/bin/fae_exec.py", line 13, in main
       args.run()
     File "/home/cloud/fae/fae/arguments.py", line 321, in run
       asyncio.run(run_commands(args))
     File "/usr/lib/python3.12/asyncio/runners.py", line 194, in run
       return runner.run(main)
              ^^^^^^^^^^^^^^^^
     File "/usr/lib/python3.12/asyncio/runners.py", line 118, in run
       return self._loop.run_until_complete(task)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
     File "/usr/lib/python3.12/asyncio/base_events.py", line 687, in run_until_complete
       return future.result()
              ^^^^^^^^^^^^^^^
     File "/home/cloud/fae/fae/arguments.py", line 280, in run_commands
       await cmd.execute()
     File "/home/cloud/fae/fae/metadata_actions/remove.py", line 136, in execute
       await metadata.remove(self._keys)
     File "/home/cloud/fae/fae/metadata.py", line 429, in remove
       deep_remove_by_path(self._user_metadata, keys)
     File "/home/cloud/fae/fae/metadata.py", line 87, in deep_remove_by_path
       raise MetadataException(f"Key not found: {final}")
   fae.metadata.MetadataException: Key not found: nonexistent
   Command failed with expected error
