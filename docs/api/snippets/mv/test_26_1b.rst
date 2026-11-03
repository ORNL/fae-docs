26.1b The moved link has none

.. code-block:: console

   $ fae repo_a/s2.txt get; echo "exit=$?"
   ERROR repo_a/s2.txt is a symbolic link to t.txt; fae keeps no metadata on links. Name the file it points to instead: repo_a/t.txt
   exit=1

.. code-block:: console

   $ fae u.txt set u=1; ln -s u.txt su.txt; mv u.txt ../repo_b/
