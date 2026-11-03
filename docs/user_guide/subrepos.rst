Nested Repositories (Subrepositories)
=====================================

A FAE repository can live inside another one: a project-wide repository at
``/project/phoenix``, say, with a separate repository for ``analysis/`` that
can be shared or published on its own. A nested repository is a
**subrepository**.

.. Example output on this page was captured from FAE 3.7.1; absolute paths
   are shortened to /project/phoenix.

Where metadata goes
-------------------

Metadata always goes to the **closest** ``.fae`` above the file, whichever
directory you run the command from. Only the nearest repository counts; one
further up never takes a file that belongs to a nearer one.

.. code-block:: console

   $ cd /project/phoenix
   $ fae ./analysis/a.txt set 'stage="final"'    # stored in analysis/.fae
   $ fae ./top.txt set 'stage="final"'           # stored in phoenix/.fae

The subrepository's own root directory (``analysis/`` itself) is an entry in
its **parent**, so ``fae analysis edit`` edits it in ``phoenix/.fae``.

A file in a repository that is neither this one nor beneath it is refused,
even for reading. From inside a subrepository you cannot reach the parent's
files:

.. code-block:: console

   $ cd /project/phoenix/analysis
   $ fae ../top.txt get stage
   ERROR Error file /project/phoenix/top.txt is in a different repository /project/phoenix, you cannot add it to this one /project/phoenix/analysis.

Run the command from the parent, or from the directory that holds the
file.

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

Other commands with ``-r`` from a parent
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Not every command treats subrepositories the same way:

.. list-table::
   :header-rows: 1
   :widths: 34 33 33

   * - From the parent, with ``-r``
     - Recorded subrepository
     - Unrecorded subrepository
   * - ``find``, ``get``
     - included
     - left out (``find --private`` includes it)
   * - ``rm``, ``ingest``
     - left out
     - left out
   * - ``set``
     - **written to**
     - **written to**

.. warning::

   ``fae . -r set`` in a parent also sets the key on every file in every
   subrepository below it, recorded or not. ``rm`` and ``ingest`` never reach
   into a subrepository, so ``fae . -r rm`` from the parent does not undo it;
   run ``rm`` inside each subrepository.

Recording a subrepository
-------------------------

``fae init`` inside an existing repository does **not** record the new
repository in its parent unless you ask, because that writes to a different
repository, which may be shared. Without ``--register`` it prints a note:

.. code-block:: console

   $ cd /project/phoenix/analysis
   $ fae init
   INFO /project/phoenix/analysis is inside /project/phoenix and is not recorded in it.
     Searches from the parent span it only with --private; 'fae subrepo add /project/phoenix/analysis' records it.

To record it, use ``--register``:

.. code-block:: console

   $ fae init --register        # record it in phoenix/.fae/subrepo.json

The record is a list of paths relative to the parent:

.. code-block:: json

   {
       "version": 1,
       "children": [
           "analysis"
       ]
   }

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
                 POSIX                    FAE
       PATH      MODE        AUDIENCE     DECLARED     REGISTERED
       analysis  drwxrws---  shared(adm)  shared(adm)  registered
       nested2   drwx------  private      private      unregistered
       scratch   -           missing      -            registered

It lists subrepositories that are present but unrecorded (``nested2``), and
ones that are recorded but missing (``scratch``). A **NOTE** column appears
when something needs attention, for example ``more permissive than FAE
sharing policy`` for a subrepository whose ``.fae`` was opened up by hand
rather than with ``fae share set``.

``fae subrepo add`` prints ``Recorded analysis.`` and ``fae subrepo rm`` prints
``Removed analysis.``. Removing a record does not touch the subrepository.

Private subrepositories are never advertised
--------------------------------------------

Recording a subrepository writes its path into the parent, where everyone
who can read the parent sees it. So a subrepository whose ``.fae`` is
readable by **fewer** people than its parent's is not recorded there. (When
both are private, recording works.)

``fae subrepo add`` refuses with exit code ``78``:

.. code-block:: text

   ERROR Refusing to add /project/phoenix/secret to /project/phoenix.
     The parent's .fae is readable by the group 'adm', the child's by you only.
     Recording the child there would publish its path to people who cannot open it.
     Open the child first (fae share set <group>, run inside the child), or leave it out -- it stays discoverable to you.

``fae init --register`` prints the same reason as a warning, but still exits
``0``, so in a script check ``fae subrepo ls`` afterwards:

.. code-block:: text

   WARNING /project/phoenix/secret was NOT recorded in /project/phoenix: the parent's .fae is readable by the group 'adm' and this repository is readable by you only.
     Recording it would publish this path to people who cannot open it. Share this repository first, or leave it unrecorded.

The refusal leaves no trace of the child in the parent. Such a subrepository
still works normally; search it from the parent with ``--private``.

For the same reason, ``fae share set <group>`` on a parent refuses, with exit
code ``78``, while it records a subrepository the new group could not open,
and changes nothing:

.. code-block:: text

   refusing to share this repository while 1 subrepository would be exposed

     Sharing with 'adm' makes this repository's .fae readable by that
     group, and .fae/subrepo.json names these subrepositories inside it.
     The group would learn their paths without being able to open them.

       analysis    readable by you only

     Fix one of:
       * stop advertising it, for each one above:
           fae subrepo rm analysis
       * open the subrepository first, run inside it:
           fae share set adm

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
run it inside each one. Naming a subrepository's file from the parent uses
the subrepository's plugins, and warns if it has none:

.. code-block:: text

   WARNING /project/phoenix/analysis/x.log: no ingestion plugin is installed in /project/phoenix/analysis, the repository that owns it.
     Install one there: cd /project/phoenix/analysis && fae plugin install <path>

The daemon
----------

Your daemon watches every repository you have run ``fae init`` in, nested or
not, and a move between a parent and a subrepository carries the metadata
across like any move between repositories (see :doc:`daemon`).
