Quickstart
==========

This guide walks you through the basic operations of FAE.

Setup Global Configuration and Daemon
-------------------------------------

FAE runs a background daemon to auto detect file movement across the
fileystem, within and between FAE repositories. The setup command initializes
this daemon as well as global configuration in $HOME/.fae-global.

.. code-block:: console

   $ fae setup

   Daemon already running (v0.8.0).


Initialize a Repository
-----------------------

FAE stores metadata in a ``.fae`` directory within your working directory. Initialize a repository:

.. code-block:: console

   $ cd /path/to/your/data
   $ fae init
   

Check the status of the Repository
-----------------------------------
To ensure the repository and the FAE daemon process are running correctly, run the status command.

.. code-block:: console

   $ fae status
   Repository
           /home/bob/fae_workspace
   Daemon Service Health (datafed-dev)
           HEALTHY v0.8.0 — watching this repository
   Metadata
           2 tracked, 1 present, 1 orphaned
   Orphaned Metadata Detected
           file2.txt
               possible move:  cherry  (identical content)


Install a Plugin
----------------

Plugins can be used in conjunction with the ingest command to automatically extract metadata from a file.

.. code-block:: console

   $ fae plugin install https://github.com/ORNL/fae-nwchem/archive/refs/tags/v0.0.0.zip


Verify Plugin Installation
--------------------------

Once a plugin is installed you can verify it with the ls command.

.. code-block:: console

   $ fae plugin ls
   Plugins:
    - fae-nwchem : 0.0.0


Setting Metadata
----------------

Assign metadata to a file using the ``set`` command:

.. code-block:: console

   $ fae myfile.txt set .author = "Jane Doe"
   $ fae ./bam14.txt set .equipment[3].afm.resolution = "nm" 


Retrieving Metadata
-------------------

Retrieve metadata with the ``get`` command:

.. code-block:: console

   $ fae books/the_shining get author
   "Stephen King"
   $ fae run1/afm.data get experiment.temperature
   300
   $ fae myfile.txt get .equipment[3].afm.resolution
   20


Finding Files
-------------

Search for files based on metadata criteria:

.. code-block:: console

   $ fae . -r find .experiment.temperature \> 250
   run1/afm.data
   $ fae . -r find .author == "Stephen King" and .published == true
   books/carrie.pdf
   books/the_shining.pdf


