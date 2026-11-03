Repository Commands
===================

FAE has two kinds of command. **File commands** name a path first, then the
action: ``fae <path>... [-r] set|get|rm|edit|find|ingest`` (see
:doc:`metadata_operations`). **Repository commands**, on this page, name the
command first and take no path:

.. code-block:: console

   $ fae <command> [subcommand] [options]

This page lists every repository command with its options and exit codes.
Each section links to the User Guide page that explains it.

.. Exit codes and messages on this page were checked by hand against FAE
   3.7.2 on 2026-11-03.

.. list-table::
   :header-rows: 1
   :widths: 22 48 30

   * - Command
     - What it does
     - Explained in
   * - `fae setup`_
     - Prepare FAE for use on this machine
     - :doc:`../user_guide/installation`
   * - `fae version`_
     - Print the installed version
     - :doc:`../user_guide/installation`
   * - `fae init`_
     - Create a repository, or start using one
     - :doc:`../user_guide/concepts`
   * - `fae status`_
     - Report the repository's state
     - :doc:`../user_guide/status`
   * - `fae cache`_
     - Build, check or clear the find and tab-completion caches
     - :ref:`find-cache`, :doc:`../user_guide/completion`
   * - `fae share`_
     - Share a repository with a group, or stop
     - :doc:`../user_guide/sharing`
   * - `fae subrepo`_
     - Manage the subrepositories recorded in this one
     - :doc:`../user_guide/subrepos`
   * - `fae plugin`_
     - List, install and trust ingest plugins
     - :doc:`../user_guide/custom_plugins`
   * - `fae daemon`_
     - Manage the background daemon
     - :doc:`../user_guide/daemon`

Every command accepts ``-h``/``--help``. Commands other than ``setup``,
``version`` and ``daemon`` work on the repository containing the current
directory; outside one they exit ``1``. A command line that cannot be parsed
exits ``2``. See :ref:`exit-codes` for the codes shared by all commands.

fae setup
---------

.. code-block:: console

   $ fae setup

Run once after installing FAE, on each machine you use. It creates your
global state directory, adds a tab-completion line to ``~/.bashrc`` or
``~/.zshrc``, and, unless ``daemon.autostart`` is off, installs one
``@reboot`` crontab entry and starts the daemon (or replaces one running an
older version). Safe to run again. No options. Exits ``0``; problems with
crontab are warnings.

fae version
-----------

.. code-block:: console

   $ fae version
   3.7.2

No options. The running daemon may be an older version after an upgrade;
``fae daemon status`` shows its version.

fae init
--------

.. code-block:: console

   $ fae init [--register]

.. list-table::
   :header-rows: 1
   :widths: 20 80

   * - Option
     - Effect
   * - ``--register``
     - Also record the new repository in the enclosing one, so searches from
       the parent include it without ``--private``. Refused, with a warning,
       for a repository fewer people can read than the parent.

Creates ``.fae`` in the current directory. On an existing ``.fae`` (a
repository a colleague created, or a clone), it changes no metadata and keeps
the sharing policy; it adds the repository to your list, so your daemon
watches it. Exits ``0``, including when ``--register`` is refused (check with
``fae subrepo ls``); ``1`` if ``fae setup`` has not been run.

fae status
----------

.. code-block:: console

   $ fae status [--scan | --no-scan | --dry-run] [--rehash]

.. list-table::
   :header-rows: 1
   :widths: 20 80

   * - Option
     - Effect
   * - ``--scan``
     - Check everything, however long it takes, and look for orphans across
       the whole tree.
   * - ``--no-scan``
     - Report only what is already recorded; read nothing else.
   * - ``--dry-run``
     - Estimate how long ``--scan`` would take; change nothing.
   * - ``--rehash``
     - Also recompute the content hash of every tracked file, and update the
       records that are out of date. Implies ``--scan``; reads every file in
       full. Your metadata is never changed.

Without options, ``status`` spends about one second (``status.scan_budget``)
and reports what it found. It reports the repository, its sharing state, the
daemon on this machine, the number of tracked, present and orphaned paths,
the find cache, and any damaged or orphaned metadata. It always exits ``0``
inside a repository, whatever it finds.

fae cache
---------

.. code-block:: console

   $ fae cache build  [find | tab-completion | all]
   $ fae cache status [find | tab-completion | all]
   $ fae cache clear  [find | tab-completion | all]
   $ fae cache get    [GROUP]

.. list-table::
   :header-rows: 1
   :widths: 20 80

   * - Subcommand
     - Effect
   * - ``build``
     - Rebuild the cache(s) from the metadata. The only way to create the
       find cache, and the only way to drop removed keys and values from the
       tab-completion cache.
   * - ``status``
     - Whether the find cache is fresh or stale, and why, and what the
       tab-completion cache holds. Changes nothing.
   * - ``clear``
     - Remove the cache(s).
   * - ``get``
     - Show the key groups the find cache was built with.

With no argument, ``build``, ``status`` and ``clear`` act on both caches.
Setting ``find_cache.enabled`` to ``false`` (or ``FAE_FIND_CACHE=0``) stops
``find`` from using the cache.

fae share
---------

.. code-block:: console

   $ fae share status
   $ fae share set [--yes]
   $ fae share set <group> [--yes]
   $ fae share set --private [--yes]
   $ fae share set --adopt

.. list-table::
   :header-rows: 1
   :widths: 25 75

   * - Form
     - Effect
   * - ``status``
     - Report the recorded policy and whether ``.fae`` matches it. Changes
       nothing.
   * - ``set``
     - Re-apply the recorded policy, repairing entries that have drifted.
   * - ``set <group>``
     - Share with ``<group>``: record it and apply it across ``.fae``.
   * - ``set --private``
     - Stop sharing.
   * - ``set --adopt``
     - Record the permissions already on ``.fae`` as the policy, changing
       nothing on disk.
   * - ``--yes``, ``-y``
     - Do not ask before changing permissions. Without a terminal, ``set``
       does not ask.

``share status`` always exits ``0``. ``share set`` exits ``0`` when the tree
matches the policy; ``1`` for a usage error such as an unknown group; ``73``
when entries owned by other users could not be fixed (each is named with its
owner); ``77`` when you are not a member of the group; ``78`` when the change
would expose files, such as a recorded subrepository the group cannot read,
or ``--adopt`` on a ``.fae`` readable by everyone. Answering no to its
question changes nothing.

fae subrepo
-----------

.. code-block:: console

   $ fae subrepo ls
   $ fae subrepo add <path>
   $ fae subrepo rm <path>

.. list-table::
   :header-rows: 1
   :widths: 20 80

   * - Subcommand
     - Effect
   * - ``ls``
     - List every subrepository beneath this one, recorded or not, with a
       note on each.
   * - ``add``
     - Record a subrepository in this one, so searches from here include it.
       Exits ``78`` if fewer people can read it than this repository, ``1``
       if ``<path>`` is not a repository.
   * - ``rm``
     - Stop recording a subrepository. Its metadata is untouched. Exits ``0``
       even if it was not recorded.

No options.

fae plugin
----------

.. code-block:: console

   $ fae plugin ls
   $ fae plugin install [PATH_OR_URL] [--yes] [--allow-key-overlap] [--allow-world-writable]
   $ fae plugin trust NAME... | --all [--yes [--allow-world-writable]]

.. list-table::
   :header-rows: 1
   :widths: 30 70

   * - Form or option
     - Effect
   * - ``ls``
     - List the plugins installed in this repository: version, whether its
       environment is usable, and whether you trust its content.
   * - ``install PATH_OR_URL``
     - Install a plugin from a local directory, a ``.zip`` or ``.tar.gz``
       archive of one, or an ``http(s)`` URL of such an archive, and trust
       it. Git URLs are not accepted.
   * - ``install``
     - With no argument, build the environment of every plugin you trust
       here. Run it after cloning, after trusting a plugin, or after a pull
       that changed a plugin's ``requirements.txt``.
   * - ``trust NAME...``, ``--all``
     - Show a plugin's files and requirements, and ask whether to trust its
       current content on your account.
   * - ``--yes``, ``-y``
     - ``install``: replace an installed plugin without asking. ``trust``:
       trust without asking. Required without a terminal.
   * - ``--allow-key-overlap``
     - Install even though another plugin provides one of the same keys for
       the same file types.
   * - ``--allow-world-writable``
     - With ``--yes``, accept a plugin that any user on the machine could
       have modified. Without it, ``--yes`` refuses such a plugin.

Plugins are per repository, so these run inside one.

fae daemon
----------

.. code-block:: console

   $ fae daemon status
   $ fae daemon start
   $ fae daemon stop
   $ fae daemon restart
   $ fae daemon repos
   $ fae daemon prune [--dry-run] [--yes]

.. list-table::
   :header-rows: 1
   :widths: 20 80

   * - Subcommand
     - Effect
   * - ``status``
     - The daemon on this machine: running or not, its process ID and
       version, and any duplicate daemons.
   * - ``start``
     - Make sure a daemon is running at this version. Leaves a healthy,
       current daemon alone, so it is safe in a job script. Exits ``1`` if
       the daemon fails to start.
   * - ``stop``
     - Stop the daemon on this machine. Exits ``0`` if none was running.
   * - ``restart``
     - Replace the running daemon with this version.
   * - ``repos``
     - List every repository you have registered, and whether it is present
       on this machine.
   * - ``prune``
     - Remove the registrations of repositories that no longer exist. Lists
       them and asks first; without a terminal it refuses and exits ``2``
       unless given ``--yes``. ``--dry-run`` lists and removes nothing. The
       list is shared by every machine that uses your global state directory.

Each machine runs its own daemon, and these commands affect only the one on
the machine where you run them.
