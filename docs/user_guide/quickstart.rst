Quickstart
==========

This guide walks you through the basic operations of FAE.

Setup Global Configuration and Daemon
-------------------------------------

FAE runs a background service to auto detect file movement across the
fileystem. The setup command initializes this daemon as well as global
configuration in $HOME/.fae-global.

.. code-block:: bash

   fae setup


Initialize a Repository
-----------------------

FAE stores metadata in a ``.fae`` directory within your working directory. Initialize a repository:

.. code-block:: bash

   cd /path/to/your/data
   fae init
   

Check the status of the Repository
----------------------------------

To ensure the repo and the FAE daemon process are running correctly run the
status command.

.. code-block:: bash

   fae status


Setting Metadata
----------------

Assign metadata to a file using the ``set`` command:

.. code-block:: bash

   fae myfile.txt set '.author="Jane Doe"'
   fae myfile.txt set '.experiment.temperature=300.5'
   fae myfile.txt set '.tags=["simulation", "validated"]'


To utilize tab completion, avoid passing as single quoted string.

.. code-block:: bash

   fae myfile.txt set .author = "Jane Doe"
   fae ./bam14.txt set .equipment[3].afm.resolution = "nm" 

Retrieving Metadata
-------------------

Retrieve metadata with the ``get`` command:

.. code-block:: bash

   fae myfile.txt get author
   fae myfile.txt get experiment.temperature
   fae myfile.txt get .equipment[3].afm.resolution

Finding Files
-------------

Search for files based on metadata criteria:

.. code-block:: bash

   fae . -r find '.experiment.temperature > 250'
   fae . -r find '.author == "Jane Doe" and .validated == true'

Background Service
------------------

Start the background service to automatically track file moves:

.. code-block:: bash

   fae service start

The service monitors your repository and ensures metadata stays attached to files even when moved with standard ``mv`` commands.
