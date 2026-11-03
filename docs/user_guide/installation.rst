Installation
============

Requirements
------------

* A POSIX operating system: Linux, macOS, or a BSD
* Python 3.12 or later
* A POSIX-compliant filesystem
* bash or zsh, for tab completion. FAE itself runs from any shell; only
  completion is limited to these two (see :doc:`completion`).

Installation from PyPI
----------------------

The package is published as ``fae-olcf``; the command it installs is ``fae``.

.. code-block:: console

   $ python3 -m venv ~/fae-venv
   $ source ~/fae-venv/bin/activate
   $ pip install fae-olcf

Install FAE into its own virtual environment. The package pins exact versions
of its dependencies, so installing it into an environment you use for other
work can upgrade or downgrade packages that environment already has.

Installation from Source
------------------------

This is not the recommended approach.

.. code-block:: console

   $ git clone https://code.ornl.gov/dlsw/fae/fae.git
   $ cd fae
   $ bazel build :fae
   $ python3 -m pip install ./bazel-bin/fae_olcf-<version>-py3-none-any.whl

Replace ``<version>`` with the version you built. ``bazel-bin`` keeps the
wheels from earlier builds, so name the file explicitly rather than using a
wildcard.

.. _installation-setup:

After Installing: ``fae setup``
-------------------------------

Run ``fae setup`` once after installing, and again after each upgrade:

.. code-block:: console

   $ fae setup

``fae setup`` changes files outside FAE's own directories. It:

#. **Creates your global state directory**, ``~/.fae-global`` (or
   ``$FAE_GLOBAL_STATE_ROOT/.fae-global``), if it does not exist. This holds
   your repository list and your user settings. See
   :doc:`../api/configuration`.

#. **Adds a tab-completion line to your shell startup file**, ``~/.bashrc`` or
   ``~/.zshrc``. See :doc:`completion` for exactly what is written and how
   to remove it.

#. **Sets up the background daemon** and starts it, unless you have turned
   the daemon off (see the note below). See :doc:`daemon` for what this
   involves.

``fae setup`` affects only the machine you run it on. See :doc:`hpc` for
systems with several login nodes.

.. note::

   **The daemon is optional.** FAE's core features (setting, viewing,
   editing, removing, searching, and ingesting metadata) work without it. The
   daemon adds conveniences, such as carrying a file's metadata along when the
   file is moved with an ordinary ``mv``. See :doc:`daemon` for what it does.

   Even if you never run ``fae setup``, the daemon is started automatically
   by the first command that uses metadata (``fae <path> set``, ``get``,
   ``find``, and so on) and by ``fae init``. If you do not want the daemon,
   turn it off in your user config file, ``~/.fae-global/config.json``:

   .. code-block:: json

      {"daemon": {"autostart": false}}

   or with the environment variable ``FAE_DAEMON_AUTOSTART=0``, which takes
   precedence over the file. With the daemon turned off, no command starts it,
   and ``fae setup`` does only steps 1 and 2. Stop a daemon that is already
   running with ``fae daemon stop``. See :doc:`../api/configuration`.

   Turning the daemon off does not undo an earlier ``fae setup``, which may
   have added an entry to your crontab that starts the daemon when the
   machine boots. Run ``fae setup`` again: it lists any such entry, which you
   can then remove with ``crontab -e``.

Verify Installation
-------------------

.. code-block:: console

   $ fae version
   3.7.1

``fae version`` prints the installed version. To check the optional daemon,
run ``fae daemon status`` (see :doc:`daemon`).
