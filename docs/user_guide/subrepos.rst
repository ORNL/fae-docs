Nested Repositories (Subrepositories)
=====================================

A FAE repository can live inside another one: a project-wide repository at
``/project/pheonix``, say, with a separate repository for ``analysis/`` that
can be shared or published on its own. A nested repository is a
**subrepository**.

Where metadata goes
-------------------

Metadata always goes to the **closest** ``.fae`` above the file, whichever
directory you run the command from. Only the nearest repository counts; one
further up never takes a file that belongs to a nearer one.

.. code-block:: console

   $ cd /project/pheonix
   $ fae ./analysis/a.txt set 'stage="final"'    # stored in analysis/.fae
   $ fae ./top.txt set 'stage="final"'           # stored in pheonix/.fae

The subrepository's own root directory (``analysis/`` itself) is an entry in
its **parent**, so ``fae analysis edit`` edits it in ``pheonix/.fae``.

A file in a repository that is neither this one nor beneath it is refused.

Searching from a parent
-----------------------

``find`` from a parent includes the subrepositories the parent has
**recorded**, and prints results relative to where you searched:

.. code-block:: console

   $ fae . -r find '.stage == "final"'
   top.txt
   analysis/a.txt

A subrepository that is not recorded is left out. ``--private`` also
includes your own unrecorded subrepositories, found by walking the
directories below the search root:

.. code-block:: console

   $ fae . -r find --private '.stage == "final"'
   top.txt
   analysis/a.txt
   scratch/s.txt

Without ``--private``, everyone who searches the same checkout gets the same
answer. A search started inside a subrepository never reaches up into its
parent.

Recording a subrepository
-------------------------

``fae init`` inside an existing repository does **not** record the new
repository in its parent unless you ask, because that writes to a different
repository, which may be shared. Without ``--register`` it prints a note
saying searches from the parent will need ``--private``:

.. code-block:: console

   $ cd /project/pheonix/analysis
   $ fae init --register        # record it in pheonix/.fae/subrepo.json

``subrepo.json`` is part of the parent repository, so it travels with it, as
``.gitmodules`` does. To manage it later:

.. code-block:: console

   $ fae subrepo ls                     # every subrepository below this one
   $ fae subrepo add ./analysis         # record one
   $ fae subrepo rm ./analysis          # stop recording one

``fae subrepo ls`` shows each subrepository's path, the mode of its ``.fae``,
who can read it, the sharing policy it declares, and whether this repository
records it:

.. code-block:: console

   $ fae subrepo ls
                 POSIX                 FAE
       PATH      MODE        AUDIENCE  DECLARED  REGISTERED
       analysis  drwx------  private   private   registered
       scratch   drwx------  private   private   unregistered

It also lists subrepositories that are present but unrecorded, and ones that
are recorded but missing.

Private subrepositories are never advertised
--------------------------------------------

Recording a subrepository writes its path into the parent, where everyone
who can read the parent sees it. So a subrepository whose ``.fae`` is
readable by **fewer** people than its parent's is not recorded there:

* ``fae init --register`` and ``fae subrepo add`` refuse and say why;
* the refusal leaves no trace of the child in the parent.

Such a subrepository still works normally; search it from the parent with
``--private``.

For the same reason, ``fae share set <group>`` on a parent refuses while it
records a subrepository the new group could not open, and changes nothing.
``fae subrepo ls`` highlights a recorded subrepository that the parent's
readers cannot open, in case one drifts into that state later.

Plugins and ingest
------------------

Each repository has its own plugins. A subrepository does **not** use its
parent's plugins: the repository a file belongs to decides which plugin
ingests it, and each repository uses its own installed version. Install the
plugins you need in each subrepository. ``--use`` cannot pick a plugin from
another repository.

``fae . -r ingest`` from a parent does not descend into subrepositories;
run it inside each one.
