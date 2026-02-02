Background Daemon
=================

FAE includes a background daemon that monitors filesystem events and ensures
metadata associations persist even when files are moved using standard commands.

Why a Background Daemon?
------------------------

Without the daemon, moving a file with ``mv`` would orphan its metadata:

.. code-block:: console

   # Without the daemon: metadata becomes orphaned
   $ fae data.csv set .author = "Jane"
   $ mv data.csv results/data.csv
   $ fae results/data.csv get author
   # Returns nothing!
   $ fae status
   # Reports: orphaned metadata exists for ./data.csv

The daemon observes filesystem events and automatically updates
metadata associations:

.. code-block:: console

   # With daemon running: metadata follows the file
   $ fae data.csv set .author = "Jane"
   $ mv data.csv results/data.csv
   $ fae results/data.csv get author
   "Jane"

How It Works
------------

The daemon implements the **observer pattern** to monitor filesystem events:

1. **File Move Detection**: When a file is moved within a FAE repository, or between two FAE repositories, the daemon detects the event and updates the mapping file.

2. **State Synchronization**: The daemon maintains synchronization between files in a FAE repository and their metadata stored in the ``.fae`` directory.

3. **Cross-Repository Moves**: If a file moves between FAE repositories, metadata is transferred to the destination repository.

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

The ``fae setup`` command configures the daemon to start automatically by adding entries to ``.bashrc`` (for immediate shell sessions) and the user's crontab (for persistence across reboots):

.. code-block:: console

   $ fae setup

Checking Status
^^^^^^^^^^^^^^^

Use ``fae status`` to check if the daemon is running and detect any orphaned metadata:

.. code-block:: console

   $ fae status
   Daemon Service Health
        HEALTHY

Stopping the Daemon
^^^^^^^^^^^^^^^^^^^

There are currently no built-in start/stop commands. To stop the daemon, kill the process directly. The PID is stored in ``~/.fae-global/daemon.lock``:

.. code-block:: console

   $ cat ~/.fae-global/daemon.lock
   12345
   $ kill 12345

Alternatively, find the process with ``ps``:

.. code-block:: console

   $ ps aux | grep fae_daemon
   $ kill <pid>

When the Daemon Isn't Running
-----------------------------

If the daemon is not running when files are moved, metadata associations will not be updated. This results in orphaned metadata.

**Detecting orphaned metadata:**

.. code-block:: console

   $ fae status
   # Reports orphaned metadata for files that were moved

**Reattaching orphaned metadata:**

To reattach orphaned metadata, move or create a file with the matching name in the original location. FAE will reassociate the metadata with the file.

Limitations
-----------

File Identification
^^^^^^^^^^^^^^^^^^^

The daemon uses multiple signals to track file identity across moves:

- Content hash (SHA256) for files with content
- Filename matching for empty files
- Hash of immediate children for directories
- Inode comparison when available

**Known limitation**: Cross-filesystem moves of empty files or directories rely solely on name matching, which can produce incorrect associations. See `Roadmap <roadmap.html>`_ for planned improvements using extended attributes.

→ See `Roadmap <roadmap.html>`_ for known limitations on parallel filesystem support.
