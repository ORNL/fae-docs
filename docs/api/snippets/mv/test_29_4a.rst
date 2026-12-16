.. code-block:: console

   $ cd "repo_a" && fae incoming.txt mv target.txt; echo "exit=$?"
   ERROR repo_a/target.txt already exists. Nothing was moved; use -f to overwrite it (its metadata is replaced too, if repo_a/incoming.txt has any).
   exit=1
