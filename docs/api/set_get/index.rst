Set and Get Commands
====================

The ``set`` Command
-------------------

Assigns metadata to one or more files.

Syntax
^^^^^^

.. code-block:: console

   $ fae <file> set '<key>=<value>'

Value Types
^^^^^^^^^^^

**Strings** (must be quoted):

.. code-block:: console

   $ fae file.txt set 'name="John Doe"'
   $ fae file.txt set 'description="A long description with spaces"'

**Numbers** (integers and floats):

.. code-block:: console

   $ fae file.txt set 'count=42'
   $ fae file.txt set 'temperature=273.15'
   $ fae file.txt set 'ratio=1.5e-6'

**Booleans**:

.. code-block:: console

   $ fae file.txt set 'validated=true'
   $ fae file.txt set 'published=false'

**Arrays**:

.. code-block:: console

   $ fae file.txt set 'tags=["alpha", "beta", "gamma"]'
   $ fae file.txt set 'measurements=[1.2, 3.4, 5.6]'

**Nested Objects** (using dot notation):

.. code-block:: console

   $ fae file.txt set 'experiment.name="thermal"'
   $ fae file.txt set 'experiment.params.temp=300'
   $ fae file.txt set 'experiment.params.pressure=101.325'

The ``get`` Command
-------------------

Retrieves metadata from a file.

Syntax
^^^^^^

.. code-block:: console

   $ fae <file> get [key]

If no key is specified, returns all metadata for the file.

Examples
^^^^^^^^

.. code-block:: console

   # Get specific key
   $ fae file.txt get name
   
   # Get nested key
   $ fae file.txt get experiment.params.temp
   
   # Get all metadata
   $ fae file.txt get
   
   # Get as JSON
   $ fae file.txt get --json



.. _examples_set_get:

Set Get Examples
----------------

Examples generated from the ``set_get`` test suite.

.. toctree::
   :maxdepth: 2

   group_1
   group_2
   group_3
   group_4
   group_5
   group_6
   group_7
   group_8
   group_9
   group_10
   group_11
   group_12
   group_13
   group_14
   group_15
   group_16
   group_17
   group_18
   group_19
   group_20
   group_21
   group_22
   group_23
   group_24
   group_25
   group_26
   group_27
   group_28
   group_29
   group_30
   group_31
   group_32
   group_33
   group_34
   group_35
   group_36
   group_37
   group_38
   group_39
   group_40
   group_41
   group_42
   group_43
   group_44