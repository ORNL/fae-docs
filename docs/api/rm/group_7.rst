.. _examples_rm_group_7:

Error Handling
==============

Tests error conditions and failure modes for the rm command.

DESIGN DECISIONS:

- Removing a non-existent key produces an error with 'Key not found'
- Out-of-bounds array indices produce an error with 'Invalid list index'
- Non-existent nested paths produce an error with 'Key not found'
- Error messages are informative and help users diagnose the problem
- Failed operations don't corrupt existing data
- The file's metadata remains unchanged on error

Proper error handling prevents silent failures. Users need to know when
an operation didn't succeed and why, especially in scripts where a failed
removal might indicate a logic error or changed data structure.


.. _example_rm_test_7_1:

Remove non-existent key fails
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Attempting to remove a key that doesn't exist should fail

**Command:**

.. code-block:: console

   $ fae_rm_attr 'fruits.txt' '.nonexistent'
   Exit code: 1
   Traceback (most recent call last):
     File "/home/brownjs/software/open/fae_all/fae_venv/bin/fae", line 6, in <module>
       sys.exit(main())
                ^^^^^^
     File "/home/brownjs/software/open/fae_all/fae/bin/fae_exec.py", line 13, in main
       args.run()
     File "/home/brownjs/software/open/fae_all/fae/fae/arguments.py", line 429, in run
       asyncio.run(run_commands(args))
     File "/usr/lib/python3.12/asyncio/runners.py", line 195, in run
       return runner.run(main)
              ^^^^^^^^^^^^^^^^
     File "/usr/lib/python3.12/asyncio/runners.py", line 118, in run
       return self._loop.run_until_complete(task)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
     File "/usr/lib/python3.12/asyncio/base_events.py", line 691, in run_until_complete
       return future.result()
              ^^^^^^^^^^^^^^^
     File "/home/brownjs/software/open/fae_all/fae/fae/arguments.py", line 359, in run_commands
       await cmd.execute()
     File "/home/brownjs/software/open/fae_all/fae/fae/metadata_actions/remove.py", line 187, in execute
       await metadata.apply_and_save(lambda m: m.remove(self._keys))
     File "/home/brownjs/software/open/fae_all/fae/fae/metadata.py", line 551, in apply_and_save
       await result
     File "/home/brownjs/software/open/fae_all/fae/fae/metadata.py", line 694, in remove
       deep_remove_by_path(self._user_metadata, keys)
     File "/home/brownjs/software/open/fae_all/fae/fae/metadata.py", line 171, in deep_remove_by_path
       raise MetadataException(f"Key not found: {final}")
   fae.metadata.MetadataException: Key not found: nonexistent
   Command failed with expected error

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_7_1``.


.. _example_rm_test_7_2:

Out-of-bounds index fails
~~~~~~~~~~~~~~~~~~~~~~~~~

Attempting to remove at index beyond array length should fail

**Command:**

.. code-block:: console

   $ fae_rm_attr 'fruits.txt' '.items[10]'
   Exit code: 1
   Invalid list index: attempt to remove index 10 from ['a', 'b'] which is of length 2
   Command failed with expected error

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_7_2``.


.. _example_rm_test_7_3:

Non-existent nested path fails
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Attempting to remove from a path that doesn't exist should fail

**Command:**

.. code-block:: console

   $ fae_rm_attr 'fruits.txt' '.a.x.y'
   Exit code: 1
   Traceback (most recent call last):
     File "/home/brownjs/software/open/fae_all/fae_venv/bin/fae", line 6, in <module>
       sys.exit(main())
                ^^^^^^
     File "/home/brownjs/software/open/fae_all/fae/bin/fae_exec.py", line 13, in main
       args.run()
     File "/home/brownjs/software/open/fae_all/fae/fae/arguments.py", line 429, in run
       asyncio.run(run_commands(args))
     File "/usr/lib/python3.12/asyncio/runners.py", line 195, in run
       return runner.run(main)
              ^^^^^^^^^^^^^^^^
     File "/usr/lib/python3.12/asyncio/runners.py", line 118, in run
       return self._loop.run_until_complete(task)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
     File "/usr/lib/python3.12/asyncio/base_events.py", line 691, in run_until_complete
       return future.result()
              ^^^^^^^^^^^^^^^
     File "/home/brownjs/software/open/fae_all/fae/fae/arguments.py", line 359, in run_commands
       await cmd.execute()
     File "/home/brownjs/software/open/fae_all/fae/fae/metadata_actions/remove.py", line 187, in execute
       await metadata.apply_and_save(lambda m: m.remove(self._keys))
     File "/home/brownjs/software/open/fae_all/fae/fae/metadata.py", line 551, in apply_and_save
       await result
     File "/home/brownjs/software/open/fae_all/fae/fae/metadata.py", line 694, in remove
       deep_remove_by_path(self._user_metadata, keys)
     File "/home/brownjs/software/open/fae_all/fae/fae/metadata.py", line 156, in deep_remove_by_path
       raise MetadataException(f"Key not found: {key}")
   fae.metadata.MetadataException: Key not found: x
   Command failed with expected error

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_7_3``.


.. _example_rm_test_7_4:

Numeric dot notation fails
~~~~~~~~~~~~~~~~~~~~~~~~~~

Using .array.0 instead of .array[0] should fail with helpful message

**Command:**

.. code-block:: console

   $ fae_rm_attr 'fruits.txt' '.numbers.0'
   Exit code: 1
   Traceback (most recent call last):
     File "/home/brownjs/software/open/fae_all/fae_venv/bin/fae", line 6, in <module>
       sys.exit(main())
                ^^^^^^
     File "/home/brownjs/software/open/fae_all/fae/bin/fae_exec.py", line 13, in main
       args.run()
     File "/home/brownjs/software/open/fae_all/fae/fae/arguments.py", line 429, in run
       asyncio.run(run_commands(args))
     File "/usr/lib/python3.12/asyncio/runners.py", line 195, in run
       return runner.run(main)
              ^^^^^^^^^^^^^^^^
     File "/usr/lib/python3.12/asyncio/runners.py", line 118, in run
       return self._loop.run_until_complete(task)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
     File "/usr/lib/python3.12/asyncio/base_events.py", line 691, in run_until_complete
       return future.result()
              ^^^^^^^^^^^^^^^
     File "/home/brownjs/software/open/fae_all/fae/fae/arguments.py", line 359, in run_commands
       await cmd.execute()
     File "/home/brownjs/software/open/fae_all/fae/fae/metadata_actions/remove.py", line 187, in execute
       await metadata.apply_and_save(lambda m: m.remove(self._keys))
     File "/home/brownjs/software/open/fae_all/fae/fae/metadata.py", line 551, in apply_and_save
       await result
     File "/home/brownjs/software/open/fae_all/fae/fae/metadata.py", line 693, in remove
       keys = extract_all_keys_dot_notation(dot_keys)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
     File "/home/brownjs/software/open/fae_all/fae/fae/metadata_utils.py", line 144, in extract_all_keys_dot_notation
       raise MetadataUtilsValueException(
   fae.metadata_utils.MetadataUtilsValueException: Invalid path: numeric key '.0' must use bracket notation '[0]'
   Command failed with expected error

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_7_4``.

