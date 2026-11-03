Checking a Repository
=====================

``fae status`` reports on the repository you are in: its sharing policy, the
health of your daemon on this machine, how many tracked files are still
present, the find cache, damaged metadata, and *orphaned* metadata whose file
is no longer where it was recorded.

.. Example output on this page was captured from FAE 3.7.1; paths are shown
   as /path/to/project.

.. code-block:: console

   $ fae status

   Repository
       /path/to/project

   Sharing
       declared   private
       effective  you only           in sync

   Daemon Service Health (login1)
       STOPPED

   Metadata
       4 tracked, 3 present, 1 orphaned

   Cache
       absent — run `fae cache build` to create it

   Orphaned Metadata Detected
       run3.h5
           possible move:  archive/run3.h5  (identical content)

Here ``run3.h5`` was moved to ``archive/`` while no daemon was running, so
its metadata stayed at the old path. ``fae status`` found a file with
identical content and suggests it as the likely new location. Paths are shown
relative to the repository root.

Each orphan is followed by one of:

* ``possible move:  <path>  (identical content)``: a file in this repository
  with the content the orphan was recorded with; ``N possible moves:`` lists
  several.
* ``no matching file found in this repository``: nothing has that content,
  for example because the file was deleted, moved out of the repository, or
  edited after the move.
* ``<part> damaged (<reason>) — cannot match by content``: the orphan's
  stored record is unreadable (see `Damaged metadata`_).

To restore orphaned metadata, move the file back to the path the metadata was
recorded at; see :doc:`daemon` for what else can be done.

.. note::

   ``fae status`` **always exits 0**, whatever it reports. A script cannot use
   its exit status to detect orphans or damage.

How much it checks
------------------

Counting files and looking for orphans means visiting every tracked path,
which takes time on a large repository. So ``fae status`` is **time-boxed**:

.. list-table::
   :header-rows: 1
   :widths: 30 70

   * - Command
     - What it does
   * - ``fae status``
     - Checks for about one second, then reports. If it finishes, the
       counts and the orphan list are current. On a very large repository
       it does not start the walk at all.
   * - ``fae status --scan``
     - Checks everything, however long it takes.
   * - ``fae status --no-scan``
     - Checks nothing; reports the counts recorded by the last complete
       scan.
   * - ``fae status --dry-run``
     - Estimates how long ``--scan`` would take, and changes nothing.
   * - ``fae status --rehash``
     - Checks everything, and also brings every stored content hash up to
       date (see `Out-of-date hashes`_).

The time allowed is the ``status.scan_budget`` setting (see
:doc:`../api/configuration`). "A very large repository" means one whose
mapping is larger than about 32 MB, roughly 400,000 tracked files: reading it
alone could take longer than the budget, so a plain ``fae status`` reports the
recorded counts instead.

``--dry-run`` samples a few documents to make its estimate:

.. code-block:: text

   Scan estimate
       4 tracked documents
           sampled 4: 58 us/document at concurrency 4
       estimated: 0 ms
           last full scan: 2026-11-02 22:35 at 87 us/document

**Reading the counts.** When the counts are current, they appear on their
own. When ``fae status`` could not check everything in time, or you used
``--no-scan``, it shows the counts from the last complete scan with the time
of that scan, and does not list orphans by name:

.. code-block:: console

   Metadata
       4 tracked, 3 present, 1 orphaned      (scanned 2026-10-03 01:04)

If there has never been a complete scan, it says so rather than guessing:

.. code-block:: console

   Metadata
           not counted yet — run `fae status --scan`

So on a large repository, a plain ``fae status`` with no orphans listed does
not mean there are none. After work done while the daemon was stopped, on
another node, or with tools FAE did not see, run ``fae status --scan``.

Out-of-date hashes
------------------

FAE stores a content hash for every tracked file. It is how a moved file is
recognised, by the daemon and by the ``possible move`` suggestions above. The
hash is written when the file is first given metadata, and afterwards kept up
to date only by a daemon watching the repository. So a file edited while no
daemon was watching keeps the hash of its old contents: for example while the
daemon was stopped, on a machine without one, or in a shared repository where
you had not run ``fae init`` (see :doc:`concepts`).

``--rehash`` hashes every tracked file that is on disk, and updates the
records that differ:

.. code-block:: console

   $ fae status --rehash
   ...
   Metadata
       4 tracked, 3 present, 1 orphaned

   Hashes
       3 tracked files rehashed, 1 record updated
   ...

* It **reads every tracked file in full**, so it takes as long as reading all
  of your data.
* It updates only FAE's own records of the files. Your metadata is never
  changed, and the find cache stays fresh.
* It implies ``--scan``, and cannot be combined with ``--no-scan`` or
  ``--dry-run``:

  .. code-block:: text

     ERROR --rehash cannot be combined with --no-scan: it hashes every tracked file and updates their records, which needs a full scan and changes the repository.

Damaged metadata
----------------

``fae status`` also reports metadata it cannot read. When a whole file in
``.fae`` will not parse, it is reported once: which file it is, where the
parser stopped and the text there, the entry the fault is most likely in, and
every tracked file it makes unreadable:

.. code-block:: console

   Damaged Metadata
       .fae/metadata/user/00000000.json  (user document)
           malformed JSON at line 15, column 2: Expecting property name enclosed in double quotes
               14 |         "v": 2,
               15 |  dlf       "record": {
                  |  ^
           likely in: cat.txt
           files: cat.txt, dog.txt, file.txt, hello.txt, my_sample.kv, old_sample.txt, sample.kv

Here someone typed ``dlf`` into the metadata of ``cat.txt``. Because FAE
stores the metadata of many files together in one file, the other six cannot
be read either until the stray text is removed.

Damage confined to a single file's entry is one line naming that file, and
says whether it is your metadata or FAE's own record of the file::

       notes/a.txt  (fae record: missing field 'hash')

Other commands name the damage as they run into it: ``get`` and ``set`` give
the file and position for each file they could not read, ``find`` names the
damaged file once before saying how many files it skipped, and a command that
cannot continue prints the same explanation as above. A damaged
``.fae/local.json`` is named by every command, which then treats the
repository as private. Once the damage is repaired, the report clears on the
next check.

The find cache
--------------

The **Cache** section reports the find cache, which ``fae cache build``
creates (``fae cache --help`` describes it):

* ``absent — run `fae cache build` to create it``: there is none; ``find``
  reads the metadata directly, which is correct but slower on a large
  repository.
* ``fresh (cheap check; `fae cache status` verifies every file)``: it matches
  the metadata, as far as a quick check can tell.
* stale: metadata has changed since it was built. ``find`` notices this and
  does not use it, so results are still correct; ``fae cache build`` rebuilds
  it.

Your daemon
-----------

The **Daemon Service Health** section reports only the daemon for your user
on the machine where you run the command:

.. code-block:: text

   Daemon Service Health (<host>)
       HEALTHY v3.7.1 — watching this repository

* ``HEALTHY … — NOT watching this repository``, followed by ``(repository not
  registered; run `fae init` here to register it)``: the daemon is running,
  but this repository is not on your list, so moves here are not followed.
* ``WARNING: daemon is running vX but this CLI is vY``, followed by ``(the
  daemon is out of date; run `fae daemon restart` to bring it up to date)``.
  ``fae status`` is the only command that compares the versions.
* ``STOPPED``, ``STALE``, ``DUPLICATE_DAEMON`` or ``UNKNOWN``: see
  :doc:`daemon`.

``fae status`` never starts the daemon. On a cluster, check each node you use
(see :doc:`hpc`). ``fae daemon status`` gives more detail about the daemon
itself.

