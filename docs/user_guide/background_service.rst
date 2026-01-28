Background Daemon
=================

FAE includes a background daemon that monitors file system events and ensures
metadata associations persist even when files are moved using standard commands.

Why a Background Daemon?
-------------------------

Without the background daemon, moving a file with ``mv`` would orphan its metadata:

.. code-block:: bash

   # Without the daemon: metadata becomes orphaned
   fae data.csv set 'author="Jane"'
   mv data.csv results/data.csv
   fae results/data.csv get author  # Returns nothing!
   fae status # Returns: orphaned metadata exists for ./data.csv

The background daemon observes filesystem events and automatically updates
metadata associations:

.. code-block:: bash

   # With daemon: metadata follows the file
   fae service start
   fae data.csv set 'author="Jane"'
   mv data.csv results/data.csv
   fae results/data.csv get author  # Returns "Jane"

Service Commands
----------------

Running the 
^^^^^^^^^^^^^^^^^^^^

.. code-block:: bash

   fae service start

Start with verbose logging:

.. code-block:: bash

   fae service start --verbose

Stopping the Service
^^^^^^^^^^^^^^^^^^^^

.. code-block:: bash

   fae service stop

Checking Status
^^^^^^^^^^^^^^^

.. code-block:: bash

   fae service status

Restarting
^^^^^^^^^^

.. code-block:: bash

   fae service restart

How It Works
------------

The background service implements the **observer pattern** to monitor filesystem events:

1. **File Move Detection**: When a file is moved within a FAE repository, or between two FAE repositories, the daemon detects the event and updates the metadata state files.

2. **State Synchronization**: The daemon helps maintain synchronization between the files located in a FAE repository and their sister metadata files  stored in the ``.fae`` directory.

3. **Cross-FAE-Repository Moves**: If a file moves between FAE repositories, metadata is transferred to the destination repository.

Supported Events
^^^^^^^^^^^^^^^^

The service monitors and handles:

* File moves (``mv``)
* File renames
* File deletions (optionally preserves metadata history)
* Directory moves (updates all contained files)

Configuration
-------------

Service configuration is stored in ``~/.fae-global/service.yaml``:

.. code-block:: yaml

   # Background service configuration
   service:
     # Directories to monitor (default: all initialized .fae repos)
     watch_paths:
       - /home/user/data
       - /scratch/project
     
     # Event debounce interval (milliseconds)
     debounce_ms: 100
     
     # Log level: debug, info, warning, error
     log_level: info
     
     # Log file location
     log_file: ~/.fae-global/service.log
     
     # Preserve metadata for deleted files
     preserve_deleted: true
     preserve_days: 30

Autostart Configuration
-----------------------

Linux (systemd)
^^^^^^^^^^^^^^^

Create a user service file at ``~/.config/systemd/user/fae.service``:

.. code-block:: ini

   [Unit]
   Description=FAE Background Service
   After=default.target
   
   [Service]
   ExecStart=/usr/local/bin/fae service start --foreground
   Restart=on-failure
   RestartSec=5
   
   [Install]
   WantedBy=default.target

Enable and start:

.. code-block:: bash

   systemctl --user enable fae
   systemctl --user start fae

macOS (launchd)
^^^^^^^^^^^^^^^

Create ``~/Library/LaunchAgents/com.fae.service.plist``:

.. code-block:: xml

   <?xml version="1.0" encoding="UTF-8"?>
   <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" 
     "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
   <plist version="1.0">
   <dict>
       <key>Label</key>
       <string>com.fae.service</string>
       <key>ProgramArguments</key>
       <array>
           <string>/usr/local/bin/fae</string>
           <string>service</string>
           <string>start</string>
           <string>--foreground</string>
       </array>
       <key>RunAtLoad</key>
       <true/>
       <key>KeepAlive</key>
       <true/>
   </dict>
   </plist>

Load the service:

.. code-block:: bash

   launchctl load ~/Library/LaunchAgents/com.fae.service.plist

Troubleshooting
---------------

Service Won't Start
^^^^^^^^^^^^^^^^^^^

Check the log file:

.. code-block:: bash

   cat ~/.fae-global/service.log

Verify no other instance is running:

.. code-block:: bash

   ps aux | grep "fae service"

Metadata Not Tracking Moves
^^^^^^^^^^^^^^^^^^^^^^^^^^^

1. Ensure the service is running: ``fae service status``
2. Verify the directory is being watched
3. Check for filesystem event support (inotify on Linux, FSEvents on macOS)

High CPU Usage
^^^^^^^^^^^^^^

If monitoring many files, increase the debounce interval:

.. code-block:: yaml

   service:
     debounce_ms: 500
