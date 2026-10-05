HPC and Shared Filesystems
==========================

FAE is built for HPC centres: home directories and project spaces on shared
or parallel filesystems such as NFS and Lustre, used from many login,
data-transfer and compute nodes, by several people at once. This page
collects the design decisions that matter in that setting and what each one
means for you. Details live on the linked pages.

One daemon per user per node
----------------------------

Moving metadata with a file relies on filesystem events, and the kernel only
reports events for changes made on its own machine. So each user runs their
own daemon on each node, and a move is followed only if your daemon is
running on the node where the move happens. Moving metadata with a file is a
best-effort convenience (see :doc:`daemon`).

Daemons on different nodes, and daemons of different users watching the same
shared repository, run side by side without interfering. Your daemon's lock
and log are named after the node, so one home directory shared across nodes
holds a separate lock and log for each.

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

Shared project spaces
---------------------

A repository created with ``fae init`` in a group-owned project directory
with the setgid bit and group write is shared with that group from the
start. Every member can then read and write all of its metadata, including
the paths and content hashes of every tracked file. See :doc:`sharing` for
the full rules, including what FAE refuses to record.

**Users and groups must match across nodes.** The filesystem stores numeric
user and group IDs. A user or group with a different number on another node
is, to the filesystem, a different user or group, so the same account must
have the same uid, and the share group the same gid, on every node that uses
the repository.

**Repairing permissions is limited to what you own.** Only a file's owner
(or root) can change its mode or group. In a repository several people have
written to, ``fae share set`` repairs what it can, names every entry it could
not repair together with its owner, and exits ``73``. Each named owner then
runs ``fae share set`` once.

**Copies and clones are not shared.** The sharing policy is stored per
machine and is not committed to git, and a clone's files get your umask. Run
``fae share set <group>`` in a fresh clone or copy to share it, or ``fae
share set --private`` to keep it to yourself (see :ref:`versioning-with-git`).

Locking and simultaneous writers
--------------------------------

Several users, on several nodes, can change metadata in the same repository
at the same time. If another writer changes a file's metadata while you save,
FAE re-reads it and applies your change on top, so both changes land; if it
cannot get a turn after several retries it exits ``75`` without saving
anything, and the command is safe to re-run. A ``fae`` process killed while
holding a lock never leaves metadata half-written, and other users can
continue. See :doc:`architecture`.

Keeping load on the metadata server low
---------------------------------------

On a parallel filesystem, every file created and every ``stat`` or ``open``
is work for the metadata server. FAE's storage is designed around that:

* **Few files in .fae.** Metadata is packed into shard files of at most
  about 1,024 entries each, and the number of shards doubles as a repository
  grows. Ten million tracked files need about 16,000 shards per store rather
  than ten million files. See :doc:`../api/configuration`.
* **Searches read shards, not files.** ``find`` reads each shard once
  without taking a lock, rather than opening one file per tracked path.
* **The find cache is built on request.** ``fae cache build`` creates a
  cache that lets ``find`` skip metadata that cannot match. It is never built
  as a side effect of other commands. See :ref:`find-cache`.
* **fae status is time-boxed.** By default it spends about one second
  checking the repository and reports what it found; ``fae status --scan``
  checks everything. See :doc:`status`.

What has been tested
--------------------

The multi-user test suite (``fae_test_suite/tests/shared``) drives two real
user accounts against one repository. Its most recent recorded runs:

.. list-table::
   :header-rows: 1
   :widths: 20 16 12 52

   * - Environment
     - FAE version
     - Nodes
     - Result
   * - Local disk
     - 3.0.0
     - 1
     - All checks passed
   * - NFS
     - 2.2.0
     - 2
     - 84 passed, 1 failed (a subrepository check)
   * - Lustre (virtual machines)
     - 0.6.3
     - 2
     - Passed

