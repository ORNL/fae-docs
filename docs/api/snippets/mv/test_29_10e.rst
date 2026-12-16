.. code-block:: console

   $ cd "repo_a" && fae stuck_dir/stuck.dat free.dat mv many_out; echo "exit=$?"
   ERROR repo_a/stuck_dir/stuck.dat could not be moved to repo_a/many_out/stuck.dat: Permission denied.
   exit=1
