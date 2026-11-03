26.2c The dangling link has none

.. code-block:: console

   $ fae repo_a/su.txt get; echo "exit=$?"
   ERROR repo_a/su.txt is a symbolic link to u.txt; fae keeps no metadata on links. Name the file it points to instead: repo_a/u.txt
   exit=1

.. code-block:: console

   $ fae v.txt set v=1; ln v.txt hv.txt; rm v.txt (within the window)
