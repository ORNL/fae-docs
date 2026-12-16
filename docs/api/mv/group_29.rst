.. _examples_mv_group_29:

Explicit mv beside a running daemon
===================================

Tests that \`fae <path> mv <dest>\` moves a file and its metadata itself,
and that a running daemon -- which sees the very same rename -- does not
conflict with it.

DESIGN DECISIONS:

- The command and the daemon run the same movers; the second to arrive
  finds the metadata already moved and does nothing

- The command starts no daemon and needs none (the no-daemon half is
  covered by the unit tests, tests/test\_action\_mv.py)

- An existing destination is refused without -f; a destination outside
  every repository is refused; a refusal moves nothing

- A move already made with plain mv is finished by naming both paths
- A directory moved between repositories takes every tracked path below it
- Many paths in one command move together; one that cannot be moved is
  reported (exit 1) and does not stop the others

- Between repositories, a destination that already carries the same user
  metadata keeps its document untouched; one that carries different
  metadata is replaced and its displaced document removed

Every assertion here runs with the daemon HEALTHY, so each fae mv races the
daemon's handling of the same event.


.. _example_mv_test_29_1a:

fae mv exits 0
~~~~~~~~~~~~~~

**Move metadata:**

.. code-block:: console

   $ cd "repo_a" && fae one.txt mv renamed.txt; echo "exit=$?"
   exit=0


.. _example_mv_test_29_1d:

metadata followed
~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_a/renamed.txt get kind
   "explicit"


.. _example_mv_test_29_1e:

nothing left at the old name
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Command:**

.. code-block:: console

   $ fae repo_a/one.txt get; echo "exit=$?"
   exit=3


.. _example_mv_test_29_2a:

cross-repo fae mv exits 0
~~~~~~~~~~~~~~~~~~~~~~~~~

**Move metadata:**

.. code-block:: console

   $ cd "repo_a" && fae renamed.txt mv "repo_b/subdir"; echo "exit=$?"
   exit=0


.. _example_mv_test_29_2b:

metadata followed to the other repo
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_b/subdir/renamed.txt get kind
   "explicit"


.. _example_mv_test_29_2c:

source repo no longer tracks it
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Command:**

.. code-block:: console

   $ fae repo_a/renamed.txt get; echo "exit=$?"
   exit=3


.. _example_mv_test_29_3a:

directory fae mv exits 0
~~~~~~~~~~~~~~~~~~~~~~~~

**Move metadata:**

.. code-block:: console

   $ cd "repo_a" && fae run mv finished; echo "exit=$?"
   exit=0


.. _example_mv_test_29_3b:

child metadata followed
~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_a/finished/a.dat get n
   1


.. _example_mv_test_29_3c:

nested child metadata followed
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_a/finished/deep/b.dat get n
   2


.. _example_mv_test_29_3d:

old child path untracked
~~~~~~~~~~~~~~~~~~~~~~~~

**Command:**

.. code-block:: console

   $ fae repo_a/run/a.dat get; echo "exit=$?"
   exit=3


.. _example_mv_test_29_4a:

existing destination is refused
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Move metadata:**

.. code-block:: console

   $ cd "repo_a" && fae incoming.txt mv target.txt; echo "exit=$?"
   ERROR repo_a/target.txt already exists. Nothing was moved; use -f to overwrite it (its metadata is replaced too, if repo_a/incoming.txt has any).
   exit=1


.. _example_mv_test_29_4c:

refused move left the destination metadata
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_a/target.txt get who
   "old"


.. _example_mv_test_29_4d:

-f overwrites
~~~~~~~~~~~~~

**Move metadata:**

.. code-block:: console

   $ cd "repo_a" && fae incoming.txt mv -f target.txt; echo "exit=$?"
   exit=0


.. _example_mv_test_29_4e:

source metadata wins
~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_a/target.txt get who
   "new"


.. _example_mv_test_29_5a:

destination outside every repo is refused
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Move metadata:**

.. code-block:: console

   $ cd "repo_a" && fae target.txt mv "<mv-outside>/target.txt"; echo "exit=$?"
   ERROR <mv-outside>/target.txt is outside every fae repository, so the metadata of repo_a/target.txt could not follow it. Nothing was moved. Use mv to move it without its metadata (`fae repo_a/target.txt rm` first if the metadata should not be left behind).
   exit=1


.. _example_mv_test_29_5c:

metadata stayed
~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_a/target.txt get who
   "new"


.. _example_mv_test_29_6a:

finishing a plain mv exits 0
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Move metadata:**

.. code-block:: console

   $ cd "repo_a" && fae hand.txt mv hand_moved.txt; echo "exit=$?"
   exit=0


.. _example_mv_test_29_6b:

metadata is at the destination
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_a/hand_moved.txt get moved
   "by hand"


.. _example_mv_test_29_6c:

nothing left at the source
~~~~~~~~~~~~~~~~~~~~~~~~~~

**Command:**

.. code-block:: console

   $ fae repo_a/hand.txt get; echo "exit=$?"
   exit=3


.. _example_mv_test_29_7a:

directory fae mv between repos exits 0
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Move metadata:**

.. code-block:: console

   $ cd "repo_a" && fae batch mv "repo_b/batch"; echo "exit=$?"
   exit=0


.. _example_mv_test_29_7c:

child metadata followed
~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_b/batch/item_3.dat get n
   3


.. _example_mv_test_29_7d:

last child metadata followed
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_b/batch/item_5.dat get n
   5


.. _example_mv_test_29_7e:

nested child metadata followed
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_b/batch/deep/leaf.dat get leaf
   "yes"


.. _example_mv_test_29_7f:

the directory's own metadata followed
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_b/batch get kind
   "directory"


.. _example_mv_test_29_7g:

source repo no longer tracks a child
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Command:**

.. code-block:: console

   $ fae repo_a/batch/item_3.dat get; echo "exit=$?"
   exit=3


.. _example_mv_test_29_7h:

source repo no longer tracks the directory
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Command:**

.. code-block:: console

   $ fae repo_a/batch get; echo "exit=$?"
   exit=3


.. _example_mv_test_29_8a:

-f onto a file with the same metadata exits 0
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Move metadata:**

.. code-block:: console

   $ cd "repo_a" && fae same.txt mv -f "repo_b/same.txt"; echo "exit=$?"
   exit=0


.. _example_mv_test_29_8b:

metadata is at the destination
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_b/same.txt get who
   "both"


.. _example_mv_test_29_8c:

nothing left at the source
~~~~~~~~~~~~~~~~~~~~~~~~~~

**Command:**

.. code-block:: console

   $ fae repo_a/same.txt get; echo "exit=$?"
   exit=3


.. _example_mv_test_29_9a:

-f onto a file with different metadata exits 0
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Move metadata:**

.. code-block:: console

   $ cd "repo_a" && fae differs.txt mv -f "repo_b/differs.txt"; echo "exit=$?"
   exit=0


.. _example_mv_test_29_9b:

the moved file's metadata wins
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_b/differs.txt get who
   "source"


.. _example_mv_test_29_9d:

nothing left at the source
~~~~~~~~~~~~~~~~~~~~~~~~~~

**Command:**

.. code-block:: console

   $ fae repo_a/differs.txt get; echo "exit=$?"
   exit=3


.. _example_mv_test_29_10a:

30 paths from standard input move in one command
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Move metadata:**

.. code-block:: console

   $ cd "repo_a" && ls many/*.dat | fae - mv many_out; echo "exit=$?"
   exit=0


.. _example_mv_test_29_10b:

first path's metadata followed
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_a/many_out/m_1.dat get batch
   "many"


.. _example_mv_test_29_10c:

last path's metadata followed
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_a/many_out/m_30.dat get batch
   "many"


.. _example_mv_test_29_10d:

nothing left at a source
~~~~~~~~~~~~~~~~~~~~~~~~

**Command:**

.. code-block:: console

   $ fae repo_a/many/m_15.dat get; echo "exit=$?"
   exit=3


.. _example_mv_test_29_10e:

one unmovable path among two exits 1
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Move metadata:**

.. code-block:: console

   $ cd "repo_a" && fae stuck_dir/stuck.dat free.dat mv many_out; echo "exit=$?"
   ERROR repo_a/stuck_dir/stuck.dat could not be moved to repo_a/many_out/stuck.dat: Permission denied.
   exit=1


.. _example_mv_test_29_10f:

the movable path moved with its metadata
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_a/many_out/free.dat get batch
   "free"


.. _example_mv_test_29_10h:

and kept its metadata
~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_a/stuck_dir/stuck.dat get batch
   "stuck"


.. _example_mv_test_29_11b:

metadata intact after 200 hops
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Get metadata:**

.. code-block:: console

   $ fae repo_a/hop_200.txt get hops
   "many"


.. _example_mv_test_29_11c:

an earlier name is untracked
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

**Command:**

.. code-block:: console

   $ fae repo_a/hop_100.txt get; echo "exit=$?"
   exit=3


.. _example_mv_test_29_11d:

daemon still healthy
~~~~~~~~~~~~~~~~~~~~

**Command:**

.. code-block:: console

   $ fae daemon status
   HEALTHY pid=12345 version=4.0.0 global_state=~/.fae-global

