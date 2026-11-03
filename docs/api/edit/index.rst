Edit
====

``fae <path> edit`` opens a file's metadata in your editor as a JSON document
and stores what you save. This page is the full reference; the test examples
at the end of the page show these cases as the test suite records them.

.. Outputs on this page not taken from a test were captured by hand from FAE
   3.7.2 on 2026-11-03, with a scripted editor. Error messages print absolute
   paths; the repository's path is shown as /data/run7.

Syntax
^^^^^^

.. code-block:: console

   $ fae <path>... edit [--force]

.. list-table::
   :header-rows: 1
   :widths: 20 80

   * - Option
     - Effect
   * - ``--force``
     - Apply your edit even if the metadata changed while the editor was
       open. Only matters without a terminal; at a terminal you are asked.

``edit`` is for inspecting and correcting a document by hand. For scripted
changes, use ``set`` and ``rm``.

Which editor opens
^^^^^^^^^^^^^^^^^^

The first of these that is set:

#. the ``FAE_REPO_EDITOR`` environment variable;
#. the ``editor`` setting in your user ``config.json`` (never a repository's;
   see :ref:`settings-precedence`);
#. the ``VISUAL`` environment variable;
#. the ``EDITOR`` environment variable;
#. ``vi``.

The value may include arguments. An editor that returns at once and keeps
running in its own window must be told to wait, or ``edit`` reads the file
before you have changed it. For VS Code:

.. code-block:: console

   $ export FAE_REPO_EDITOR="code --wait"

An editor that cannot be found is an error, and nothing is opened:

.. code-block:: console

   $ FAE_REPO_EDITOR=/nonexistent/editor fae b.txt edit
   ERROR Editor '/nonexistent/editor' not found or is not executable. Environment variables can be used to specify a valid editor, e.g. export FAE_REPO_EDITOR=not_an_editor

What is saved
^^^^^^^^^^^^^

What you save replaces the file's metadata **verbatim**, as long as it is a
single JSON object. Unlike ``set``, keys you delete in the editor are
removed. Quitting without saving changes nothing.

* **An empty object** (``{}``) is saved as an empty document. The file stays
  tracked, with no keys. (Removing the last key with ``rm`` untracks it.)
* **Anything other than an object**, or text that is not JSON, is refused. At
  a terminal you can reopen it to fix it, or discard it. Without a terminal,
  nothing is saved, ``edit`` exits ``1``, and your text is kept in a file the
  message names:

  .. code-block:: console

     $ fae a.txt edit
     ERROR /data/run7/a.txt: the file must contain a single JSON object, got list
       Nothing was saved. Your edit is kept at /tmp/fae-edit-a.txt-_lxle7jg.json

  The kept file is in your temporary directory (``$TMPDIR``, usually
  ``/tmp``). Delete it once you have what you need.
* **The editor's exit status is ignored.** Whatever the editor left in the
  file is saved, even if it exited with an error. To abandon an edit, quit
  without saving.

Changes made while you were editing
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

``edit`` never silently overwrites a change someone else made to the same
metadata while your editor was open. At a terminal it asks whether to apply
yours anyway, cancel, or reopen from the current version. Without a terminal,
nothing is saved, your version is kept in a file the message names, and
``edit`` exits ``1``; ``--force`` applies yours instead.

Paths
^^^^^

* **One path with no metadata** is given an empty document and opened, and
  FAE says so: naming one file means you want metadata on it.

  .. code-block:: console

     $ fae new.txt edit
     INFO /data/run7/new.txt: no metadata yet; created an empty document

  This also happens for a path that does not exist. The new entry is then
  reported by ``fae status`` as orphaned and as damaged metadata. Check the
  path before editing.
* **Several paths** are opened one after another. Those without metadata are
  skipped with a warning, so a shell wildcard never starts tracking a whole
  directory.
* **-r** is refused (``ERROR Edit does not support path recursion.``,
  exit ``1``).
* **-** is refused, because the editor needs the terminal (exit ``2``; see
  :ref:`pipelines`).
* **Symbolic links** are refused, as for ``set`` and ``rm``.

Damaged metadata
^^^^^^^^^^^^^^^^

If the stored metadata cannot be read, ``edit`` reports where and refuses to
open it rather than presenting a partial document. The test examples below
(group 4) show the messages.


.. _examples_edit:

Edit Examples
-------------

Examples generated from the ``edit`` test suite.

.. toctree::
   :maxdepth: 2

   group_1
   group_2
   group_3
   group_4
   group_5
   group_6