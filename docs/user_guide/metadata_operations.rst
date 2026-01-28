Metadata Operations
===================

This section provides detailed documentation of FAE's metadata operations.

Command Syntax
--------------

FAE commands follow this general pattern:

.. code-block:: bash

   fae <file_or_directory> [options] <command> [arguments]

Common options:

``-r, --recursive``
   Apply command recursively to directories

``-v, --verbose``
   Increase output verbosity

``--json``
   Output results in JSON format

The ``set`` Command
-------------------

Assigns metadata to one or more files.

Syntax
^^^^^^

.. code-block:: bash

   fae <file> set '<key>=<value>'

Value Types
^^^^^^^^^^^

**Strings** (must be quoted):

.. code-block:: bash

   fae file.txt set 'name="John Doe"'
   fae file.txt set 'description="A long description with spaces"'

**Numbers** (integers and floats):

.. code-block:: bash

   fae file.txt set 'count=42'
   fae file.txt set 'temperature=273.15'
   fae file.txt set 'ratio=1.5e-6'

**Booleans**:

.. code-block:: bash

   fae file.txt set 'validated=true'
   fae file.txt set 'published=false'

**Arrays**:

.. code-block:: bash

   fae file.txt set 'tags=["alpha", "beta", "gamma"]'
   fae file.txt set 'measurements=[1.2, 3.4, 5.6]'

**Nested Objects** (using dot notation):

.. code-block:: bash

   fae file.txt set 'experiment.name="thermal"'
   fae file.txt set 'experiment.params.temp=300'
   fae file.txt set 'experiment.params.pressure=101.325'

The ``get`` Command
-------------------

Retrieves metadata from a file.

Syntax
^^^^^^

.. code-block:: bash

   fae <file> get [key]

If no key is specified, returns all metadata for the file.

Examples
^^^^^^^^

.. code-block:: bash

   # Get specific key
   fae file.txt get name
   
   # Get nested key
   fae file.txt get experiment.params.temp
   
   # Get all metadata
   fae file.txt get
   
   # Get as JSON
   fae file.txt get --json

The ``rm`` Command
------------------

Removes metadata keys from a file.

Syntax
^^^^^^

.. code-block:: bash

   fae <file> rm <key>

Examples
^^^^^^^^

.. code-block:: bash

   # Remove single key
   fae file.txt rm name
   
   # Remove nested key
   fae file.txt rm experiment.params.temp
   
   # Remove entire nested object
   fae file.txt rm experiment

The ``list`` Command
--------------------

Lists files tracked by FAE.

Syntax
^^^^^^

.. code-block:: bash

   fae [directory] list [options]

Options
^^^^^^^

``-r, --recursive``
   List files recursively

``--with-metadata``
   Include metadata summary in output

Examples
^^^^^^^^

.. code-block:: bash

   # List tracked files in current directory
   fae list
   
   # List recursively
   fae . -r list
   
   # List with metadata summary
   fae . -r list --with-metadata
