Moving Files
============

``mv`` moves a file or directory and its metadata together. Introduced in
:doc:`../../user_guide/basic_usage`. A file moved with the ordinary ``mv``
command keeps its metadata only if a daemon is watching; see
`Moves Made Without FAE`_.

The examples run in a FAE repository named ``run7``. They show paths relative
to it; FAE's own messages print them in full.

Syntax
------

.. code-block:: console

   $ fae <path> mv [-f] <dest>
   $ fae <path>... mv [-f] <dir>
   $ fae - mv [-f] <dir>

``<dest>`` is the new path, or an existing directory to move into. Several
paths need an existing directory. ``-`` reads the paths from standard input,
one per line (see :ref:`pipelines`).

``mv`` does not take ``-r``: a directory always takes the metadata of every
tracked path below it along.

Options
-------

.. list-table::
   :header-rows: 1
   :widths: 20 80

   * - Option
     - Effect
   * - ``-f``, ``--force``
     - Overwrite an existing destination file. Also finish a move FAE cannot
       verify (see `Finishing a Plain mv`_).

What Moves
----------

The file or directory, as the ordinary ``mv`` would move it, and its
metadata. A file with no metadata is moved too. Moves within a repository and
between repositories, including into or out of a subrepository, are
supported.

.. include:: ../snippets/mv/test_30_1.rst

.. include:: ../snippets/mv/test_30_2.rst

.. include:: ../snippets/mv/test_30_4.rst

.. include:: ../snippets/mv/test_30_5.rst

.. include:: ../snippets/mv/test_30_3.rst

``mv`` prints nothing when it succeeds. It needs no daemon and starts none. If
one is running, it sees the same move; whichever of the two gets there first
moves the metadata, and the other leaves it alone.

While a directory's metadata is being moved, other FAE commands in the
repository may have to wait, which can be noticeable for a very large tree.

Overwriting a File
------------------

An existing destination file is refused without ``-f``:

.. include:: ../snippets/mv/test_30_6.rst

With ``-f``, the file is replaced, and the moved file's metadata replaces the
destination's:

.. include:: ../snippets/mv/test_30_7.rst

**If the moved file has no metadata, the destination keeps its own**, as it
does after an ordinary ``mv``. That metadata was written for the old contents,
so FAE warns you, and exits ``0``:

.. include:: ../snippets/mv/test_30_8.rst

When many files are overwritten this way, the first few are named and the
rest are counted.

Finishing a Plain mv
--------------------

If a file was already moved with the ordinary ``mv`` while no daemon was
watching, name the old path and the new one. Only the metadata is moved:

.. include:: ../snippets/mv/test_30_10.rst

FAE first checks that the destination is the file the metadata describes, by
its identity on the filesystem or else by its content. A file that was copied
and then edited matches neither, and is refused:

.. include:: ../snippets/mv/test_30_11.rst

It is also refused if the destination already has metadata of its own. ``-f``
overrides both checks.

What Is Refused
---------------

Every path is checked before any is moved, so a refusal moves nothing. ``mv``
refuses when:

* the destination exists as a file, without ``-f``;
* the path would replace a directory that is not empty, such as one of the
  same name inside the destination;
* the destination is outside every FAE repository, where the metadata could
  not follow. Use the ordinary ``mv`` to move the file without its metadata,
  after ``fae <path> rm`` if the metadata should not be left behind;
* the path is a FAE repository or contains one;
* the path is a symbolic link, or is reached through one;
* one path is inside another that is also being moved, or two paths would end
  up at the same destination.

A directory that is not empty is never replaced, with or without ``-f``:

.. include:: ../snippets/mv/test_30_13.rst

A destination outside every repository:

.. include:: ../snippets/mv/test_30_12.rst

When Some Paths Cannot Be Moved
-------------------------------

Once moving has begun, a path that cannot be moved does not stop the others.
The rest are moved with their metadata, and each failure is reported:

.. include:: ../snippets/mv/test_30_14.rst

If a file was moved but its metadata was not, the message says so and how to
finish.

Moves Made Without FAE
----------------------

A move made with any other tool is followed only by the daemon:

* **What triggers it.** Any move or rename the filesystem reports: the
  ordinary ``mv``, ``git mv``, a file manager or a script.
* **What it needs.** A daemon running on the machine where the move
  happens, watching the repository: run ``fae init`` in it once yourself.
* **What moves.** The metadata of the file, or of a directory and everything
  in it, within a repository or between repositories, including into or out
  of a nested one. A file moved onto one that has metadata replaces it.
* **What is not followed.** Moves made while no daemon is running, moves on
  another machine, moves to a directory outside every repository, and
  hard-linked files. Their metadata stays at the old path, and
  ``fae status`` reports it as orphaned. `Finishing a Plain mv`_ describes
  how to move it to the new path.

See :ref:`move-matching` for how the daemon recognises a moved file.

Exit Status
-----------

``0`` on success, including when ``-`` supplied no paths; ``1`` if the move
was refused, or if any path or its metadata could not be moved; ``2`` for a
usage error. See :ref:`exit-codes` for the codes shared by all commands.

See :ref:`appendix_mv` for the complete test cases.
