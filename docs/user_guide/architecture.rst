Architecture and Guarantees
===========================

This page explains the few design decisions that decide whether your
metadata stays attached to your files, and lists what FAE guarantees. Details
live on the pages linked from each section.

How FAE identifies a file
-------------------------

FAE stores metadata against a file's **path within the repository**, not
inside the file and not against its contents. When a path is first given
metadata, FAE assigns it an internal ID and records the pairing in the
repository's mapping (see :doc:`../api/configuration`).

What follows from that:

* A **copy** is a new, independent file. ``cp a.txt b.txt`` leaves the
  metadata with ``a.txt``; ``b.txt`` has none until you set it.
* Because ``find`` searches the stored metadata rather than the files, it
  still returns paths when the files themselves are not present, for example
  when only a dataset's ``.fae`` directory has been downloaded.

When metadata follows a file
----------------------------

Files are moved with ordinary tools such as ``mv`` or ``git mv``; there is
no special FAE move command. When the FAE background daemon is running on the
machine where the move happens, it carries the metadata to the new path:

* renames and moves within a repository;
* moves from one repository to another, including into and out of nested
  repositories;
* moving a directory, which carries the metadata of the directory and of
  everything inside it.

This is a **best-effort convenience, not a guarantee**. Because the daemon
reacts to filesystem events rather than wrapping a command, it works with
any tool that moves files, but it only sees moves that happen while it is
running on that machine. Each user runs their own daemon on each machine. See
:doc:`daemon` for why it works this way and how to run it on a cluster, and
:ref:`move-matching` for how a moved file is recognised.

If a file is moved somewhere FAE does not track, such as a directory outside
any repository, its metadata stays recorded at the old path. ``fae status``
reports such metadata as *orphaned* and, where it can, names a file with
identical content as a possible match (see :doc:`status`).

When you move a file onto an existing tracked file, the moved file's
metadata replaces the metadata at the destination.

Concurrency and failures
------------------------

**Simultaneous changes are merged, not lost.** If someone else changes a
file's metadata while your command is saving it, FAE re-reads the current
metadata and applies your change on top of theirs, so both changes land. It
retries a few times, waiting a little longer each time.

**When FAE cannot get a turn, nothing is half-applied.** If every retry is
beaten by another writer, the command stops with exit code ``75`` and a
message saying so. Your change was not saved, the other writer's change is
intact, and nothing partial was written. It is safe to run the same command
again.

**Searches report what they could not read.** If some stored metadata is
damaged, ``find`` still prints every match it could read, warns on stderr
that it skipped documents and suggests ``fae status``, and exits with code
``65``. The list of paths on stdout stays clean for use in scripts.

**Change metadata only through fae.** Use ``set``, ``rm`` and ``edit``
rather than editing files under ``.fae`` by hand. The merging above only
protects changes made through ``fae``.

All exit codes are listed in :doc:`../api/cli_reference`.

Guarantees
----------

.. list-table::
   :header-rows: 1
   :widths: 22 78

   * - Area
     - What FAE guarantees
   * - Copies
     - A copy never inherits metadata; only the original keeps it.
   * - Crash safety
     - A metadata file is never left half-written. If a ``fae`` process is
       killed while it holds a lock, the metadata stays complete and other
       users can continue.
   * - Concurrent use
     - Several users writing to the same file's metadata at the same time
       get no errors and no corrupted metadata.
   * - Sharing
     - In a shared repository, everyone in the group can read and write all
       of the metadata, including file paths and content hashes. Users
       outside the group are refused. FAE will not record a file the group
       could not read itself. See :doc:`sharing`.
   * - Search
     - ``find`` works from the stored metadata, with or without the files
       present.

Moving metadata with a file is not in this table: it is best effort, as
described above.
