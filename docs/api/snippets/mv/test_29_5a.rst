.. code-block:: console

   $ cd "repo_a" && fae target.txt mv "<mv-outside>/target.txt"; echo "exit=$?"
   ERROR <mv-outside>/target.txt is outside every fae repository, so the metadata of repo_a/target.txt could not follow it. Nothing was moved. Use mv to move it without its metadata (`fae repo_a/target.txt rm` first if the metadata should not be left behind).
   exit=1
