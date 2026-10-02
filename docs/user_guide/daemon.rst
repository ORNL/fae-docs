Background Daemon
=================

FAE includes a background daemon that watches your repositories and, when a
file is moved with an ordinary command, moves its metadata along with it. This
is a convenience, done on a best-effort basis (see `Best effort, by design`_).

Why a Background Daemon?
------------------------

Without the daemon, moving a file within a FAE repo, or between FAE repos with ``mv`` would orphan its metadata:

.. code-block:: console

   # Without the daemon: metadata becomes orphaned
   $ fae data.csv set 'author="Jane"'
   $ mv data.csv results/data.csv
   $ fae results/data.csv get author
   # Returns nothing!
   $ fae status
   # Reports: orphaned metadata exists for ./data.csv

The daemon observes filesystem events and automatically updates
metadata associations:

.. code-block:: console

   # With daemon running: metadata follows the file
   $ fae data.csv set 'author="Jane"'
   $ mv data.csv results/data.csv
   $ fae results/data.csv get author
   "Jane"

Best effort, by design
^^^^^^^^^^^^^^^^^^^^^^

Moving metadata with a file is a **convenience feature, not a guarantee**.
The daemon reacts to filesystem events, so it works with whatever tool moved
the file: ``mv``, ``git mv``, a file manager, or a script. You do not need a
special FAE command to reorganise data, and FAE does not need to wrap the
tools you already use. That is the advantage of the approach.

The cost is that FAE only sees moves that a daemon observes as they happen:

* the daemon must be running, for your user, on the machine where the move
  happens (see `Running on HPC and Multiple Nodes`_);
* moves made by other tools while no daemon is watching are not seen.

Treat it accordingly. If metadata must not be lost, check with
``fae status`` after reorganising data, especially after work done on
another machine or while the daemon was stopped.

How It Works
------------

The daemon implements the **observer pattern** to monitor filesystem events:

1. **File Move Detection**: When a file is moved within a FAE repository, or between two FAE repositories, the daemon detects the event and updates the mapping file.

2. **State Synchronization**: The daemon maintains synchronization between files in a FAE repository and their metadata stored in the ``.fae`` directory.

3. **Cross-Repository Moves**: If a file moves between FAE repositories, metadata is transferred to the destination repository.

.. _move-matching:

How Moves Are Matched
^^^^^^^^^^^^^^^^^^^^^

FAE stores metadata against a file's path, so when a file moves, the daemon
has to recognise the file at its new path. It uses these signals:

- Inode comparison, for renames within one filesystem
- Content hash (BLAKE3) for files with content
- For directories, a hash of the **names** of their direct children; adding,
  removing or renaming a direct child changes it, but editing file contents
  or anything deeper inside does not
- Name matching for empty files and empty directories, which have no content
  to hash

Each stored hash records the algorithm that produced it, so a future change
of algorithm makes old hashes "not comparable" rather than a false mismatch.

**Known limitation**: Cross-filesystem moves of empty files or directories rely solely on name matching, which can produce incorrect associations. See `Roadmap <roadmap.html>`_ for planned improvements using extended attributes.

Supported Events
^^^^^^^^^^^^^^^^

The daemon monitors and handles:

- File moves (``mv``)
- File renames
- File deletions
- Directory moves (updates all contained files)

Daemon Lifecycle
----------------

Setup
^^^^^
The ``fae setup`` command configures the daemon to start automatically and immediately updates the currently running daemon, if
any, to the latest installed version:

.. code-block:: console

   $ fae setup
   Daemon already running (v0.8.0).

Running ``fae setup`` again after an upgrade is safe and expected: it replaces
an outdated daemon rather than leaving two versions running. Between reboots,
the CLI also lazy-starts or upgrades the daemon automatically before commands
that depend on it, so a missing or outdated daemon self-heals on the next
``fae`` invocation without needing to rerun setup by hand.

Checking Status
^^^^^^^^^^^^^^^
Use ``fae status`` to check the daemon and repository state, including any orphaned metadata:

.. code-block:: console

   $ fae status
   Repository
           /home/bob/fae_workspace
   Daemon Service Health (datafed-dev)
           HEALTHY v0.8.0 — watching this repository
   Metadata
           2 tracked, 1 present, 1 orphaned
   Orphaned Metadata Detected
           file2.txt
               possible move:  cherry  (identical content)

The parenthesized name after ``Daemon Service Health`` identifies the daemon instance backing this repository. Because a single machine may have multiple login nodes or repositories, each daemon is identified rather than assumed to be a single global process.

When orphaned metadata is found, ``fae status`` now proposes candidate reattachment targets based on content hash matches, rather than requiring the user to guess. In the example above, ``file2.txt``'s metadata is orphaned, and ``cherry`` is flagged as a possible match because its content is identical.

Stopping the Daemon
^^^^^^^^^^^^^^^^^^^
Use the ``fae daemon`` subcommand to manage the daemon directly:

.. code-block:: console

   $ fae daemon stop        # stop the running daemon
   $ fae daemon start       # ensure a daemon is running at the installed version;
                             # idempotent — a healthy current daemon is left alone
   $ fae daemon restart     # always replace the running daemon, even if current

``start`` is the one to use in job prologues, since calling it repeatedly is
safe. ``restart`` is for forcing a daemon to reload regardless of its current
state. Stopping escalates from a graceful signal to a forced kill only if the
daemon fails to exit, so it is safe to call against a wedged daemon.

Manually killing the process is no longer necessary or recommended: doing so
bypasses the daemon's own lock and heartbeat bookkeeping and can leave a stale
lock file behind for the next start attempt to trip over.

Check its state at any time with:

.. code-block:: console

   $ fae daemon status
   HEALTHY pid=3092230 version=0.6.0

Running on HPC and Multiple Nodes
---------------------------------

There is one daemon per user per machine, and a daemon only sees changes
made on its own machine. On a cluster where your home directory and project
space are shared across login, data-transfer and compute nodes, a move is
followed only if your daemon is running on the node where the move happens.
Daemons on different nodes, and daemons of different users watching the
same shared repository, run side by side without interfering.

**Starting at boot.** ``fae setup`` installs a single ``@reboot`` entry in
your crontab (re-running it does not add another, and other cron jobs are
left alone). Run ``fae setup`` on each node you use. Where user crontabs are
not allowed, rely on lazy start or the job-script pattern below.

**Lazy start.** Every metadata command starts a daemon if none is running,
or replaces one running an older version. If that fails, the command prints
a warning and still runs. Set ``FAE_DAEMON_AUTOSTART=0`` to turn lazy start
off.

**In batch jobs.** Start the daemon at the beginning of a job that moves
files, and stop it at the end. ``fae daemon start`` is safe to call when a
daemon is already running: it leaves a healthy, current daemon alone.

.. code-block:: bash

   #!/bin/bash
   #SBATCH ...
   fae daemon start          # ensure this node's daemon is running
   cd /project/pheonix
   mv raw/run_042.h5 processed/
   fae daemon stop           # optional: stop it when the job ends

**Large trees.** The daemon uses one inotify watch per directory. On very
large trees this can reach the Linux per-user limit
(``fs.inotify.max_user_watches``), which is a kernel setting your system
administrator controls.

.. Statements in this section are asserted by:
     one launcher, idempotent, other jobs kept; lazy start kill switch and
     warn-not-fail -> fae/tests/test_daemon_installer.py
     start leaves a current daemon alone, replaces older; restart forces ->
     fae/tests/test_daemon_lifecycle.py
     daemons side by side, node-local moves, independent stop ->
     fae_test_suite/tests/shared/test_06_two_daemons.sh
   "git mv": verified by hand on 2026-10-02 (daemon v3.2.0; file rename and
   directory rename both carried metadata), but no automated test yet; see
   tracker C20. Not test-backed: the inotify watch limit (a Linux kernel
   setting).

When the Daemon Isn't Running
-----------------------------

If the daemon is not running when files are moved, metadata associations will not be updated. This results in orphaned metadata.

**Detecting orphaned metadata:**

.. code-block:: console

   $ fae status
   # Reports orphaned metadata for files that were moved

**Reattaching orphaned metadata:**

``fae status`` proposes candidate files by content hash when available. To
reattach, move the suggested file to the orphaned metadata's original path
(or vice versa); FAE reassociates the metadata once the daemon observes the
move, or on next ``fae status`` run if no daemon is watching.

Limitations
-----------

→ See `Roadmap <roadmap.html>`_ for known limitations on parallel filesystem support.
