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

How Values Work
^^^^^^^^^^^^^^^

**set assigns.** The key you name becomes exactly the value you give, and
every other key is left alone. Running the same ``set`` twice gives the same
result. A list is a single value: setting it replaces the whole list.

.. code-block:: console

   $ fae run.txt set 'steps=[1,2,3]'
   $ fae run.txt set 'steps=[9]'
   $ fae run.txt get steps
   [
       9
   ]

**+= appends** to a list, keeping duplicates. On a key that holds something
other than a list it is refused; on a missing key it creates the list.

.. code-block:: console

   $ fae run.txt set 'steps+=4'
   $ fae run.txt set 'steps+=4'
   $ fae run.txt get steps
   [
       9,
       4,
       4
   ]
   $ fae run.txt set 'count+=1'
   ERROR .../run.txt: Cannot append to count: it holds a value, not a list

**Indexes** change one element: ``steps[0]`` is the first, ``steps[-1]`` the
last, and an index one past the end appends.

**Types come from how you write the value.** Numbers, ``true``, ``false``,
``null`` and JSON objects and arrays are stored as those types. A plain word
is stored as a string, and so are bare words inside an array. A key with no
value stores ``null``. To store something that looks like a number as a
string, quote it:

.. list-table::
   :header-rows: 1
   :widths: 40 60

   * - Command
     - Stored value
   * - ``set 'count=8'``
     - the number ``8``
   * - ``set 'label="8"'``
     - the string ``"8"``
   * - ``set 'name=hello'``
     - the string ``"hello"``
   * - ``set 'flag=true'``
     - the boolean ``true``
   * - ``set 'tags=[a,b]'``
     - the list ``["a", "b"]``
   * - ``set 'code="00123"'``
     - the string ``"00123"`` (unquoted ``00123`` is rejected, because it is
       not a valid number)
   * - ``set 'x'``
     - ``null``

Use the same type for a key across files: ``find`` compares the number
``450`` and the string ``"450"`` differently.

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

.. warning::

   ``fae <file> rm`` with **no key** deletes **all** of that file's metadata.
   There is no undo.

``rm`` with no key also stops FAE tracking the file. Removing a file's last
remaining key does the same, and FAE prints a line saying the file is no
longer tracked. Setting a key on it again tracks it again. ``rm`` only changes
metadata: the file itself is never modified or deleted. See :doc:`../api/rm/index`
for the details.

Editing Metadata
----------------

``fae <file> edit`` opens the file's metadata in your editor (choose it with
``FAE_REPO_EDITOR`` or the ``editor`` setting; see :ref:`settings-precedence`). When you save and quit:

* what you saved replaces the file's metadata, provided it is still a JSON
  object; quitting without saving changes nothing;
* if what you saved is not a JSON object, it is refused. At a terminal you
  can fix it or discard it; otherwise ``edit`` exits with an error and your
  work is kept;
* if someone else changed the metadata while you were editing, ``edit``
  does not silently overwrite their change. At a terminal it asks whether to
  apply yours anyway, cancel, or reopen from the current version; otherwise
  it refuses. ``--force`` applies your version without asking.

Finding Files and Directories Matching Metadata
-----------------------------------------------

The ``find`` command searches throught the FAE user metadata and returns paths matching the criteria.

Simple Equality Search
^^^^^^^^^^^^^^^^^^^^^^

.. include:: ../api/snippets/find/test_1_1.rst

.. _pipelines:

Using fae in Pipelines
----------------------

``get``, ``set``, ``rm``, ``find`` and ``ingest`` can read their paths from
standard input. Write ``-`` where the path goes:

.. code-block:: console

   $ fae stdin -r find '.status == "failed"' | fae - set retry=true
   $ printf 'stdin/a b.txt\nstdin/c.txt\n' | fae - get --paths retry
   [
       {
           "stdin/a b.txt": true
       },
       {
           "stdin/c.txt": true
       }
   ]

``find`` prints one path per line, relative to the directory you run it from,
which is exactly what ``-`` reads, so its output can go straight into another
command, including another ``find``:

.. code-block:: console

   $ fae . -r find 'category=="fruit"' | fae - find 'price > 10'
   subdir1/file4.txt
   subdir2/file6.txt

**How the paths are read:**

* **One path per line.** Blank lines are skipped. Only the line ending is
  removed, so a space is part of the name: the line ``stdin/a b.txt`` is one
  file. To pass a space-separated list, type it on the command line instead.
* **Taken literally.** ``*``, ``?`` and ``[`` in a path from standard input
  are ordinary characters, not wildcards: a file named ``star*.txt`` is set,
  and ``starX.txt`` is not.
* **Mixed with typed paths.** ``fae c.txt - set k=v`` uses ``c.txt`` and every
  path piped in.
* **Flags after the paths.** ``-r`` applies to each path read, exactly as if
  it were typed: ``printf 'data\n' | fae - -r set k=v``.

**If no paths arrive**, for example because ``find`` matched nothing, there is
nothing to do: ``set``, ``rm``, ``find`` and ``ingest`` print a warning and
exit 0. ``get`` exits 3, its usual "nothing found":

.. code-block:: console

   $ printf '' | fae - set k=v
   WARNING no paths on standard input; nothing to do

**If nothing is piped in at all**, ``-`` refuses at once rather than waiting
for you to type paths:

.. code-block:: console

   $ fae - get status
   ERROR `-` reads paths from standard input, one per line; pipe them in,
     e.g. `fae . find '...' | fae - set KEY=VALUE`.

**set needs its metadata on the command line.** With ``-``, standard input
carries the paths, so ``fae - set`` with nothing after it is an error. Without
``-``, ``set`` still reads a whole JSON document from standard input:

.. code-block:: console

   $ printf 'stdin/c.txt\n' | fae - set
   ERROR Metadata arguments are missing.
     With `-`, standard input supplies the paths, so give the metadata on the command line:
     fae - set KEY=VALUE

   $ echo '{"doc": 1}' | fae stdin/c.txt set      # no `-`: a document

**ingest** treats piped paths as paths you named, so one no plugin claims is
reported, just as if you had typed it. A ``.`` read from standard input is a
path, not the "everything here" shorthand ``.`` is when typed.

``edit`` does not read paths from standard input. A file actually named
``-`` is written ``./-``.

.. Behaviour asserted by fae_test_suite/tests/set_get/test_40_stdin_paths.sh,
   find/test_29_stdin_paths.sh and plugin_ingest/test_05_stdin_paths.sh, and by
   fae/tests/test_stdin_paths.py, test_action_get.py, test_action_set_assign.py,
   test_remove_untrack_empty.py, test_find_cache_equivalence.py,
   test_ingest_recursion.py, test_completion_shell.py and test_fae.py. Example
   output is from those test runs.

Sharing a Repository
--------------------

By default a repository is private: only its owner can use it. To let a
POSIX group use the repository, record a sharing policy:

.. code-block:: console

   $ fae share status
   $ fae share set avengers

This gives every member of the group read and write access to the whole
``.fae`` tree, and keeps every file FAE creates afterwards conforming. A
repository created with ``fae init`` in a directory prepared for sharing is
shared from the start.

See :doc:`sharing` for the full behavior, including what happens after a
clone and how to stop sharing.

.. Value rules are asserted by fae/tests/test_action_set_assign.py and
   fae_test_suite/tests/set_get groups 21 (types) and 37 (list assignment);
   rm with no key by fae/tests/test_remove_untrack_empty.py; edit by
   fae/tests/test_action_edit_merge.py. Outputs above were captured from a
   real run on 2026-10-02.
