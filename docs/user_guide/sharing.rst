Sharing a Repository With a Group
=================================

A FAE repository is private by default. Every file and directory under
``.fae`` is created with whatever umask the writing process happened to have,
which is the correct behavior for a repository used by one person and the
wrong behavior as soon as a second person needs to work in it.

The ``fae share`` command makes that decision explicit and durable: it records
which POSIX group a repository belongs to, applies the matching group and mode
to the whole ``.fae`` tree, and keeps every file FAE creates afterwards
conforming to that decision.

Why a command is needed
-----------------------

Without a recorded policy, the permissions inside ``.fae`` are an accident of
whoever wrote last. Two symptoms follow.

Metadata files flap. A user with ``umask 022`` creates metadata readable by
the group, a user with ``umask 077`` rewrites it owner only, and readability
depends on who touched the file most recently.

.. note::

   Sharing policy is the single place in FAE that decides group and mode. No
   other part of the codebase hardcodes a permission bit.

The sharing policy
------------------

A policy is one of two things:

**private**
   FAE maintains no group or mode. New files inherit the writing process
   umask, which is the historical behavior.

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
   usage: fae share [-h] {status,set,apply} [group]

   positional arguments:
     {status,set,apply}  status: report the recorded policy and whether the .fae
                         tree conforms to it; set: record a new policy and apply
                         it across the whole tree (takes a group name, or
                         'private'); apply: re-apply the recorded policy to the
                         .fae tree, repairing anything that has drifted.
     group               For 'set': the group to share with, or 'private' to
                         stop sharing.

   options:
     -h, --help          show this help message and exit

Checking the current policy
^^^^^^^^^^^^^^^^^^^^^^^^^^^

``status`` reports the recorded policy and whether the tree matches it. It
makes no changes.

.. code-block:: console

   $ fae share status
   policy:  private
            this repository is not managed under a group policy

.. Verified output only. The shared and drifted forms of `fae share status`
   are not reproduced here because they have not been captured from a real
   run. Add them once available rather than inventing them.

Sharing with a group
^^^^^^^^^^^^^^^^^^^^

``set`` records a new policy and applies it across the entire ``.fae`` tree in
one operation.

.. code-block:: console

   $ fae share set docker
   policy:  shared with docker
            directories 2770, files 0660
   tree:    28 entries updated

Directories become ``2770`` and files become ``0660``: full access for the
owner and the group, nothing for anyone else. The setgid bit on directories is
not optional and is applied whether or not it was requested, because it is
what causes entries created later to inherit the group without every write
site in FAE having to change the group explicitly.

You must be a member of the group you are sharing with. If the group does not
exist on the machine, the operation reports that and makes no changes.

Repairing drift
^^^^^^^^^^^^^^^

``apply`` walks the ``.fae`` tree again and brings every entry back to the
recorded policy. Use it after a restore from backup, after a bulk copy that
did not preserve modes, or after any manual ``chmod`` or ``chgrp``.

Every step is an absolute assignment rather than a relative change, so an
``apply`` that is interrupted partway leaves a tree that a second ``apply``
converges. Running it on a conforming tree is a no op.

.. Output of `fae share apply` not captured yet. Do not fabricate it.

Stopping sharing
^^^^^^^^^^^^^^^^

.. code-block:: console

   $ fae share set private

Recording a private policy only stops FAE from *maintaining* group modes. It
does not by itself remove the access already granted, so ``set private`` also
closes the tree on disk: directories become ``0700`` and files become
``0600``.

.. warning::

   ``set private`` clamps existing entries to ``0700`` and ``0600``, which may
   be stricter than the modes the repository had before it was ever shared.
   New files created afterwards revert to umask derived modes, so the tree is
   not guaranteed to be internally uniform after this operation.

Group ownership is deliberately **not** changed. On a project filesystem the
group is frequently the only thing making a directory writable at all, and
changing it back is both destructive and often not permitted. Removing the
group access bits is sufficient and is reversible.

.. Output of `fae share set private` not captured yet.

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
  used when FAE resolves a repository by walking upwards.

When the recorded policy no longer matches
------------------------------------------

A recorded policy can stop being honorable in two ways: the group no longer
exists on this system, or the ``.fae`` tree no longer belongs to that group.
Both happen routinely when a repository is carried to another machine or
restored from backup.

In either case FAE treats the repository as unshared for the purposes of
writing, so ordinary operations keep working rather than failing on every
file. ``fae share status`` reports the divergence and ``fae share apply``
repairs it.

After copying or cloning a repository
-------------------------------------

A fresh clone or copy starts private by construction, because the policy file
is not committed and git preserves neither group ownership nor setgid bits.
Sharing is reestablished explicitly:

.. code-block:: console

   $ cd cloned-project
   $ fae share status
   policy:  private
            this repository is not managed under a group policy
   $ fae share set docker

Behavior on shared filesystems
------------------------------

The following are real constraints rather than defects, and are worth knowing
before running ``share`` on a large repository on NFS or Lustre.

**Repair is limited to what you own.** POSIX allows only the owner of a file,
or root, to change its mode or group. In a genuinely shared repository some
entries belong to other users. FAE repairs what it can, then names each entry
it could not repair along with its owner, and exits nonzero. It does not claim
a tree converged when it did not. The remedy is for each owner to run ``fae
share apply`` once.

**Cost scales with the size of the tree.** ``set`` and ``apply`` walk every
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
   :widths: 30 20 20 30

   * - Policy
     - Directories
     - Files
     - Notes
   * - shared (default)
     - ``2770``
     - ``0660``
     - setgid always set on directories
   * - private, on disk
     - ``0700``
     - ``0600``
     - applied by ``share set private``
   * - private, new files
     - umask derived
     - umask derived
     - FAE maintains no mode
