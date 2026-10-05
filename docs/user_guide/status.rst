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

Damaged metadata
----------------

``fae status`` also reports metadata it cannot read, naming the file it
belongs to and what is wrong, and distinguishing damage to your metadata from
damage to FAE's own record of the file. Once the damage is repaired, the
report clears on the next check.

Your daemon
-----------

The daemon section reports only the daemon for your user on the machine
where you run the command: whether it is running, whether it is watching this
repository, and whether it is older than the ``fae`` you are running. On a
cluster, check each node you use (see :doc:`hpc`). ``fae daemon status``
gives the same reading with more detail.

.. Asserted by fae/tests/test_status.py (clean counts, orphan with one,
   none or several candidates, repo-relative paths, daemon watching / not
   watching / older version) and fae/tests/test_status_damage.py
   (TestTheBudget: --no-scan reports recorded state, no summary admits it,
   deadline stops the sweep, --scan has no deadline, a truncated sweep never
   claims a complete count, budget configurable, a huge mapping is not
   parsed on the routine path, --scan overrides the cap; TestTheReport:
   damage named with its reason, record vs document distinguished, markers
   cleared when healed). Example output captured from a real run on
   2026-10-03 (repository path and host name shortened).
