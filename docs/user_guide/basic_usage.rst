Basic Usage
===========

This section covers the fundamental operations for managing metadata with FAE.

.. note::

   Examples in this documentation are automatically generated from FAE's test suite
   to ensure accuracy and correctness.

Setting Metadata
----------------

The ``set`` command assigns metadata to files. Metadata values can be strings, numbers, booleans, arrays, or nested objects.

Simple String Assignment
^^^^^^^^^^^^^^^^^^^^^^^^

.. include:: ../api/snippets/set_get/test_1_1.rst

Nested Metadata
^^^^^^^^^^^^^^^

Use dot notation to create nested metadata structures:

.. code-block:: console

   $ fae data.csv set 'experiment.name="thermal_analysis"'
   $ fae data.csv set 'experiment.parameters.temperature=450.0'
   $ fae data.csv set 'experiment.parameters.pressure=101.325'

Arrays and Lists
^^^^^^^^^^^^^^^^

Assign array values using JSON syntax:

.. code-block:: console

   $ fae results.h5 set 'tags=["simulation", "validated", "published"]'
   $ fae results.h5 set 'authors=["Smith, J.", "Doe, A."]'

Getting Metadata
----------------

The ``get`` command retrieves metadata values.

Single Values
^^^^^^^^^^^^^

.. code-block:: console

   $ fae myfile.txt get name
   $ fae myfile.txt get experiment.temperature

All Metadata
^^^^^^^^^^^^

Retrieve all metadata for a file:

.. code-block:: console

   $ fae myfile.txt get

Removing Metadata
-----------------

The ``rm`` command removes a metadata key, or with no key all of a file's
metadata:

.. code-block:: console

   $ fae myfile.txt rm name
   $ fae myfile.txt rm experiment.temperature
   $ fae myfile.txt rm

``rm`` with no key also stops FAE tracking the file. Removing a file's last
remaining key does the same, and FAE prints a line saying the file is no
longer tracked. Setting a key on it again tracks it again. ``rm`` only changes
metadata: the file itself is never modified or deleted. See :doc:`../api/rm/index`
for the details.

Finding Files and Directories Matching Metadata
-----------------------------------------------

The ``find`` command searches throught the FAE user metadata and returns paths matching the criteria.

Simple Equality Search
^^^^^^^^^^^^^^^^^^^^^^

.. include:: ../api/snippets/find/test_1_1.rst

Sharing a Repository
--------------------

By default a repository is private: everything FAE writes under ``.fae``
inherits the umask of whoever wrote it. To let a POSIX group use the
repository, record a sharing policy:

.. code-block:: console

   $ fae share status
   $ fae share set avengers

This sets directories to ``2770`` and files to ``0660`` across the whole
``.fae`` tree, and keeps every file FAE creates afterwards conforming.
Your data files are not touched.

See :doc:`sharing` for the full behavior, including what happens after a
clone and how to stop sharing.
