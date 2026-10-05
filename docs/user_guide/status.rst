Checking a Repository
=====================

``fae status`` reports on the repository you are in: its sharing policy, the
health of your daemon on this machine, how many tracked files are still
present, the find cache, damaged metadata, and *orphaned* metadata whose file
is no longer where it was recorded.

.. code-block:: console

   $ fae status

   Repository
       /project/pheonix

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

The time allowed is the ``status.scan_budget`` setting (see
:doc:`../api/configuration`).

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

Damaged repository files
------------------------

``fae status`` also reports any file in ``.fae/`` it cannot read. When a whole
file will not parse, it is reported once: which file it is, the text where
the fault is, the entry the fault is most likely in, and what is lost while
it stays broken:

.. code-block:: console

   Damaged Repository Files
       .fae/metadata/user/00000000.json  (user metadata shard)
           malformed JSON at line 15, column 2: Expecting property name enclosed in double quotes
               14 |         "v": 2,
               15 |  dlf       "record": {
                  |  ^
           likely in: cat.txt
           effect: user metadata for 7 files cannot be read
               cat.txt, dog.txt, file.txt, hello.txt, my_sample.kv, … and 2 more

Here someone typed ``dlf`` into the metadata of ``cat.txt``. Because FAE
stores the metadata of many files together in one shard, the other six files
in that shard cannot be read either until the stray text is removed.

Damage confined to a single file's entry is still one line naming that file,
and says whether it is your metadata or FAE's own record of the file that is
damaged::

       notes/a.txt  (fae record: missing field 'hash')

``fae status --scan`` also checks every other document in ``.fae/``, such as
the sharing state, the subrepository manifest and the ingest registry.

Any other command that runs into a damaged file prints the same explanation
on stderr after it finishes, prefixed with ``WARNING damaged:``. Once the
damage is repaired, the report clears on the next check.

Your daemon
-----------

The daemon section reports only the daemon for your user on the machine
where you run the command: whether it is running, whether it is watching this
repository, and whether it is older than the ``fae`` you are running. On a
cluster, check each node you use (see :doc:`hpc`). ``fae daemon status``
gives the same reading with more detail.

