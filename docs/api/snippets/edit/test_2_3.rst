Two untracked paths are both skipped and the command fails cleanly

.. code-block:: console

   $ cd 'repo' && fae ./u1.txt ./u2.txt edit
   Exit code: 1
   WARNING u1.txt: not tracked (no metadata to edit); skipping
   WARNING u2.txt: not tracked (no metadata to edit); skipping
   ERROR Nothing to edit: none of the given paths has metadata.
   Command failed with expected error
