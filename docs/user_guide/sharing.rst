Sharing a Repository With a Group
=================================

A FAE repository is private by default, unless ``fae init`` runs in a
directory an administrator has prepared for sharing (see
`Sharing at fae init`_). In a private repository every file and directory under
``.fae`` is created with whatever umask the writing process happened to have.

The ``fae share`` command makes that decision explicit and durable: it records
which POSIX group a repository belongs to, applies the matching group and mode
to the whole ``.fae`` tree, and keeps every file FAE creates afterwards
conforming to that decision.

Why a command is needed
-----------------------

Without a recorded policy, the permissions inside ``.fae`` are an accident of
whoever wrote last. Two symptoms follow.

A user with ``umask 022`` creates metadata readable by
the group, a user with ``umask 077`` rewrites it owner only, and readability
depends on who touched the file most recently.

.. note::

   Sharing policy is the single place in FAE that decides group and mode. No
   other part of the codebase hardcodes a permission bit.

Shared project spaces on HPC systems
------------------------------------

On HPC systems, a research project is usually given a shared *project space*:
a directory on the parallel filesystem that belongs to the project's Unix
group, with the setgid bit set so that everything created inside it is owned
by that group. Everyone on the project reads and writes data there.

FAE is designed for that layout. When ``fae init`` runs in a directory that
has both the setgid bit and group write, the repository is shared with that
directory's group from the start, and every member of the group can use it.
A directory without both bits gives a private repository, which other users
cannot write to.

.. important::

   **Sharing a repository gives every member of the group everything FAE
   stores about the files in it, not just the tags people set.** That is:

   * **the user metadata**: every key any member set, and every key an
     ingest plugin extracted;
   * **the path and name of every tracked file**, from the mapping;
   * **a content hash of every tracked file** (BLAKE3), from the FAE
     records.

   Every file under ``.fae`` is readable and writable by the group. Access is
   all or nothing: every member can both read and change all of it,
   including metadata another member wrote.

   A content hash can confirm a guess about a file's contents and reveals
   every change to it, so it is sensitive even when the file itself is not
   shown. For that reason FAE refuses to record a file that the group could
   not read on its own (see `Files the group cannot read`_).

Example: Bob and Susan in the pheonix project
---------------------------------------------

Bob and Susan are both members of the ``avengers`` group. Their project space
is ``/project/pheonix``, prepared the usual way: owned by ``avengers``, mode
``2770``.

**Bob creates the repository.** Because the directory is prepared for
sharing, ``fae init`` records a shared policy with no further steps:

.. code-block:: console

   bob$ cd /project/pheonix
   bob$ fae init
   bob$ fae share status          # reports: shared with avengers

**Susan joins.** She runs ``fae init`` in the same directory. This does not
re-create or change the repository; it registers the repository in Susan's
own FAE state.

.. code-block:: console

   susan$ cd /project/pheonix
   susan$ fae init

**Both work with the same metadata.** Each sees what the other wrote:

.. code-block:: console

   bob$ fae ./a.txt set 'owner="bob"'
   susan$ fae ./a.txt get owner
   "bob"

   susan$ fae ./b.txt set 'owner="susan"'
   bob$ fae ./b.txt get owner
   "susan"

Both can also write to the same file's metadata at the same time; FAE
resolves the overlap without errors or corrupted files.

**Each runs their own daemon.** Bob's and Susan's daemons can watch the same
repository side by side, and stopping one does not affect the other.

**Someone outside the group is refused.** A user who is not in ``avengers``
cannot read, set or remove metadata in the repository. ``set`` fails with exit
code ``77`` and an error that names the ``avengers`` group, rather than a
traceback, and nothing in the repository changes.

**Bob takes the repository private.** ``fae share set --private`` makes
``.fae`` owner-only (``0700``) so only Bob can enter it. The group on ``.fae``
stays ``avengers``; it is the mode that shuts Susan out, and she can no longer
read the metadata.
Re-sharing restores her access:

.. code-block:: console

   bob$ fae share set --private
   susan$ fae ./a.txt get          # fails: the repository is private
   bob$ fae share set avengers
   susan$ fae ./a.txt get          # works again

**A copy or clone starts private.** The policy is stored per machine and is
not committed to git. Susan has no access to a fresh clone of the repository
until someone runs ``fae share set avengers`` in it.

Files the group cannot read
---------------------------

Because of what sharing exposes, FAE will not record metadata for a file that
the group could not reach by itself. In a repository shared with
``avengers``, ``set`` is refused with exit code ``78`` when:

* the file is not readable by ``avengers`` (for example mode ``0600``, or
  ``0710``: run but not read), or it belongs to a different group and is not
  world-readable;
* a directory above it, up to the repository root, cannot be traversed by
  the group (for example ``2700``);
* a directory above it can be traversed but not listed (``2710``). The group
  could open the file if it knew the name, but the mapping would reveal the
  name.

Nothing about a refused file is written anywhere under ``.fae``. Exit code
``78`` is distinct from ``77``: ``77`` means *you* are not allowed in this
repository, ``78`` means the repository would expose this file. Reading with
``get`` never triggers the check.

Any of these fixes it:

.. code-block:: console

   bob$ chmod g+r secret.txt         # let the group read the file, or
   bob$ chmod g+rx private_dir       # let the group traverse the directory, or
   bob$ fae share set --private      # stop sharing the repository

If the repository's root is world-readable (``2775``), the audience is
everyone, and a file only the group can read (``0660``) is refused for the
same reason.

A file recorded while the repository was private can become exposed when the
repository is shared later. ``fae share status`` names such files.

The sharing policy
------------------

A policy is one of two things:

**private**
   Only the user who owns the repository can use it. What enforces this is
   the mode of the ``.fae`` directory itself: ``0700``, owner only. ``fae
   init`` sets it whenever it records a private policy, whatever the user's
   umask, and ``fae share set --private`` sets it on an existing repository.
   Because nobody else can enter ``.fae``, nobody else can read the paths,
   hashes or metadata inside it, and nobody else can write to it.

   A private policy does **not** assign a group. FAE never changes the group
   of a private ``.fae``: it keeps whatever group the system gave it when it
   was created, and ``share set --private`` leaves the group as it was. So if
   Bob runs ``fae init`` in a plain directory of his own, ``.fae`` belongs to
   Bob and his own group. If he runs it in a setgid project directory
   *without* group write, ``.fae`` may carry the project group, but mode
   ``0700`` still keeps every group member out. In both cases the group has
   no effect while the repository is private.

   Inside ``.fae``, FAE keeps no particular modes for a private repository;
   new files get modes from the writing user's umask. They are reachable
   only through the owner-only ``.fae`` directory.

**shared with a group**
   FAE assigns an explicit group and an explicit mode to every entry it
   creates under ``.fae``. Directories carry the setgid bit so new entries
   inherit the group automatically.

The policy is stored in ``.fae/local.json``. Three properties of that file
matter in practice:

* It is local to the machine. ``.fae/local.json`` is listed in
  ``.fae/.gitignore`` and is never committed, because git preserves neither
  group ownership nor setgid bits, and the recorded group may not exist on
  the destination system at all.
* The group is recorded by **name**, not by numeric gid, and is resolved at
  runtime.
* The record is validated against the tree it describes. A recorded group
  that no longer matches what is on disk is reported and treated as unshared
  until it is repaired, never assumed to still be in force.

Command reference
-----------------

.. code-block:: console

   $ fae share --help
   usage: fae share status
          fae share set
          fae share set <group>
          fae share set --private
          fae share set --adopt

.. list-table::
   :header-rows: 1
   :widths: 35 65

   * - Command
     - What it does
   * - ``fae share status``
     - Reports the recorded policy and whether the ``.fae`` tree conforms. Never
       changes anything and always exits 0, so it is safe in scripts.
   * - ``fae share set``
     - Re-applies the recorded policy, repairing entries that have drifted.
   * - ``fae share set <group>``
     - Records ``<group>`` as the policy and applies it to the whole tree.
   * - ``fae share set --private``
     - Stops sharing and closes the tree on disk.
   * - ``fae share set --adopt``
     - Records the permissions already on ``.fae`` as the policy and changes
       nothing on disk. Use when the modes are right but the record is stale,
       for example after setting permissions by hand.

``set`` asks before changing permissions on disk; ``--yes`` (``-y``) skips the
question.

Checking the current policy
^^^^^^^^^^^^^^^^^^^^^^^^^^^

``status`` reports the recorded policy and whether the tree matches it. It
makes no changes.

.. code-block:: console

   $ fae share status

   Share policy
       declared     private
       effective    you only (in sync)
       tree         unreachable behind an owner-only .fae
       exposed      none

``declared`` is the recorded policy and ``effective`` is who can actually
reach the metadata, with ``(CONFLICT)`` when the two disagree. ``tree`` says
whether the on-disk modes conform. ``exposed`` lists tracked files the group
cannot read, whose metadata is therefore readable by more people than the
files themselves; widen those files' permissions or go private to repair it.

Sharing with a group
^^^^^^^^^^^^^^^^^^^^

``set <group>`` records a new policy and applies it across the entire ``.fae``
tree in one operation.

.. code-block:: console

   $ fae share set avengers
   policy:  shared with avengers
            directories 2770, files 0660
   tree:    28 entries updated

The modes come from the repository root. FAE reproduces what the
administrator prepared rather than imposing its own choice:

* If the repository root has the setgid bit **and** group write, FAE copies
  its mode. A ``2770`` root gives directories ``2770`` and files ``0660``
  (group only). A ``2775`` root gives ``2775`` and ``0664``, so the metadata
  is readable by everyone, and ``fae share status`` reports the effective
  audience as ``everyone``.
* Otherwise, for example a fresh clone whose root is a plain ``0755``
  directory, FAE uses the conservative default: directories ``2770`` and
  files ``0660``. The example above is this case.

Files take the directory mode without the setgid and execute bits. The setgid
bit on directories is not optional and is applied whether or not the root
had it, because it is what causes entries created later to inherit the group
without every write site in FAE having to change the group explicitly.

The modes are decided once, when sharing is established or the group changes.
Re-running ``fae share set <group>`` for the group already recorded keeps the
recorded modes, so repairing a tree never silently changes who can read it.

You must be a member of the group you are sharing with. If the group does not
exist on the machine, the operation reports that and makes no changes.

Sharing at fae init
^^^^^^^^^^^^^^^^^^^

``fae init`` records a shared policy on its own when the repository root has
both the setgid bit and group write, using the root's group and mode as
described above. Both are required: group write alone (``0775``) is a common
accidental mode, and setgid alone is inherited by every subdirectory of a
shared parent, so either alone would share repositories nobody meant to
share. Any other root starts private.

.. code-block:: console

   $ chgrp avengers pheonix && chmod 2775 pheonix
   $ cd pheonix && fae init
   $ fae share status

   Share policy
       declared     shared with avengers
       modes        directories 2775, files 0664
       effective    everyone (in sync)
       tree         conforms
       exposed      none

To share a project area from the start, prepare its directory (group, setgid,
group write) before running ``fae init``.

Repairing drift
^^^^^^^^^^^^^^^

``fae share set`` with no argument walks the ``.fae`` tree again and brings
every entry back to the recorded policy. Use it after a restore from backup, after a bulk copy that
did not preserve modes, or after any manual ``chmod`` or ``chgrp``.

Every step is an absolute assignment rather than a relative change, so a run
that is interrupted partway leaves a tree that a second run converges. Running
it on a conforming tree is a no op.

.. code-block:: console

   $ fae share set --yes
   policy:  private
   tree:    26 closed to the group

Re-running ``fae share set <group>`` for the group already recorded also
repairs the tree, and keeps the permissions recorded when sharing was
established; it never re-decides them.

Stopping sharing
^^^^^^^^^^^^^^^^

.. code-block:: console

   $ fae share set --private --yes
   policy:  private
   tree:    0 closed to the group

Recording a private policy only stops FAE from *maintaining* group modes. It
does not by itself remove the access already granted, so ``set --private`` also
closes the tree on disk: directories become ``0700`` and files become
``0600``.

.. warning::

   ``set --private`` clamps existing entries to ``0700`` and ``0600``, which may
   be stricter than the modes the repository had before it was ever shared.
   New files created afterwards revert to umask derived modes, so the tree is
   not guaranteed to be internally uniform after this operation.

Group ownership is deliberately **not** changed. On a project filesystem the
group is frequently the only thing making a directory writable at all, and
changing it back is both destructive and often not permitted. Removing the
group access bits is sufficient and is reversible.

Scope: what is and is not touched
---------------------------------

The policy applies to entries inside a ``.fae`` directory and nothing else.

* Your data files are never modified. FAE publishes metadata *about* them; it
  does not own their permissions.
* A path with no ``.fae`` component is out of scope by construction.
* ``~/.fae-global`` stays per user, as its recorded contract requires.
* Symlinks are neither followed nor modified. A symlink mode is not meaningful
  on Linux, and following one could walk out of the repository entirely.
* When repositories are nested, the innermost ``.fae`` wins, matching the rule
  used when FAE resolves a repository by walking upwards. See
  :doc:`subrepos`.

When the recorded policy no longer matches
------------------------------------------

A recorded policy can stop being honorable in two ways: the group no longer
exists on this system, or the ``.fae`` tree no longer belongs to that group.
Both happen routinely when a repository is carried to another machine or
restored from backup.

In either case FAE treats the repository as unshared for the purposes of
writing, so ordinary operations keep working rather than failing on every
file. ``fae share status`` reports the divergence and ``fae share set``
repairs it.

After copying or cloning a repository
-------------------------------------

A fresh clone or copy starts private by construction, because the policy file
is not committed and git preserves neither group ownership nor setgid bits.
Sharing is reestablished explicitly:

.. code-block:: console

   $ cd cloned-project
   $ fae share status

   Share policy
       declared     private
       effective    you only (in sync)
       tree         unreachable behind an owner-only .fae
       exposed      none
   $ fae share set avengers

Behavior on shared filesystems
------------------------------

The following are real constraints rather than defects, and are worth knowing
before running ``share`` on a large repository on NFS or Lustre.

**Repair is limited to what you own.** POSIX allows only the owner of a file,
or root, to change its mode or group. In a genuinely shared repository some
entries belong to other users. FAE repairs what it can, then names each entry
it could not repair along with its owner, and exits nonzero. It does not claim
a tree converged when it did not. The command exits 73 in this case. The remedy is for
each owner to run ``fae share set`` once.

**Cost scales with the size of the tree.** ``set`` walks every
entry under ``.fae`` and issue a ``stat`` plus up to two metadata changing
syscalls per entry. On Lustre this is metadata server traffic and is not free
on a large repository.

**Propagation between login nodes is not instantaneous.** Each process caches
the policy and revalidates it against the state file timestamp and size. On a
network filesystem, attribute caching means a policy changed on one login node
may not be observed on another until that cache expires.

.. note::

   Cross node behavior of the sharing policy has not been validated end to
   end. Treat the paragraph above as a design expectation rather than a
   measured result.

Mode reference
--------------

.. list-table::
   :header-rows: 1
   :widths: 34 18 18 30

   * - Situation
     - Directories
     - Files
     - Notes
   * - Shared, root prepared (setgid + group write)
     - root's mode, e.g. ``2770`` / ``2775``
     - e.g. ``0660`` / ``0664``
     - at ``fae init`` or ``share set <group>``
   * - Shared, root not prepared
     - ``2770``
     - ``0660``
     - default for ``share set <group>``
   * - Shared, same group set again
     - recorded modes
     - recorded modes
     - never re-decided
   * - Private, on disk
     - ``0700``
     - ``0600``
     - applied by ``share set --private``
   * - Private, new files
     - umask derived
     - umask derived
     - FAE maintains no mode

Setgid is always set on shared directories.
