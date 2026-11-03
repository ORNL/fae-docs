Find
====

FAE provides sophisticated query capabilities for finding files based on their metadata.

The ``find`` Command
--------------------

Searches for files matching metadata criteria.

Basic Syntax
^^^^^^^^^^^^

.. code-block:: console

   $ fae <directory> find '<query>'

Recursive search:

.. code-block:: console

   $ fae <directory> -r find '<query>'

Query Syntax
------------

Quoting the query is recommended but not required. Tab completion of keys,
operators and values works either way (see :doc:`../../user_guide/completion`).

An unquoted query is read by your shell first, so characters the shell treats
specially must be escaped with a backslash: ``>`` and ``<`` (otherwise the
shell redirects to or from a file), parentheses, and the double quotes around
string values. These two commands are equivalent:

.. code-block:: console

   $ fae . -r find '.status == "done" and .count > 10'
   $ fae . -r find .status == \"done\" and .count \> 10

Comparison Operators
^^^^^^^^^^^^^^^^^^^^

.. list-table::
   :header-rows: 1
   :widths: 20 30 50

   * - Operator
     - Description
     - Example
   * - ``==``
     - Equal to
     - ``.status == "complete"``
   * - ``!=``
     - Not equal to
     - ``.status != "failed"``
   * - ``<``
     - Less than
     - ``.temperature < 300``
   * - ``<=``
     - Less than or equal
     - ``.temperature <= 300``
   * - ``>``
     - Greater than
     - ``.temperature > 273.15``
   * - ``>=``
     - Greater than or equal
     - ``.count >= 10``

Logical Operators
^^^^^^^^^^^^^^^^^

.. list-table::
   :header-rows: 1
   :widths: 20 30 50

   * - Operator
     - Description
     - Example
   * - ``and``
     - Logical AND
     - ``.temp > 300 and .pressure < 100``
   * - ``or``
     - Logical OR
     - ``.status == "pass" or .status == "skip"``

To select files where a key is present but does
not have a given value, combine an existence test with ``!=``:

.. code-block:: console

   $ fae . -r find '.status and .status != "failed"'

The existence test matters. On its own, ``.status != "failed"`` also matches
files that have no ``status`` key at all, because a missing key compares as
``null``. The same applies to ``<`` and ``<=`` against strings and booleans.
Comparisons against numbers do not match missing keys.

Selecting files that *lack* a key ("not tagged yet") cannot currently be
expressed.

Key Access Notation
^^^^^^^^^^^^^^^^^^^

**Dot notation** for nested keys:

.. code-block:: console

   $ fae . -r find '.experiment.parameters.temperature > 300'
   $ fae . -r find .experiment.parameters.temperature \> 300

**Keys with special characters** such as ``-`` are written in double quotes,
as in jq:

.. code-block:: console

   $ fae . -r find '."special-key" == "value"'
   $ fae . -r find .\"special-key\" == \"value\"

**Array indices** use brackets:

.. code-block:: console

   $ fae . -r find '.measurements[0] > 10'
   $ fae . -r find .measurements[0] \> 10

Arrays
^^^^^^

A plain path steps through objects only. To look inside an array you must
say so:

.. list-table::
   :header-rows: 1
   :widths: 30 70

   * - Query
     - Matches
   * - ``a.b == 1``
     - ``{"a": {"b": 1}}``, but **not** ``{"a": [{"b": 1}]}``
   * - ``a[].b == 1``
     - any element of the array ``a`` whose ``b`` is 1
   * - ``a[0].b == 1``
     - only the first element (``[-1]`` is the last)
   * - ``a[][].b == 1``
     - an array of arrays: each ``[]`` descends one level

A path that ends at an array still matches: ``tags`` matches a file whose
``tags`` key holds a list.

**Named bindings** tie several conditions to the *same* array element. With
plain ``[]``, each condition may be satisfied by a different element:

.. code-block:: console

   # someone over 30, and someone (possibly someone else) who is a PI
   $ fae . -r find 'people[].age > 30 and people[].role == "PI"'

   # one person who is both over 30 and a PI
   $ fae . -r find 'people[p].age > 30 and people[p].role == "PI"'

A binding name is any identifier (``p``, ``x``, ``person``). Using different
names, such as ``[x]`` and ``[y]``, lets the conditions match different
elements.

.. Array and binding rules are asserted by fae_test_suite/tests/find test
   groups 15 (indexes), 17 (named bindings) and 27 (plain paths stop at
   arrays; one [] per level). The quoting, escaping and quoted-key examples
   were run by hand on 2026-10-02; the old bracket form .["special-key"]
   fails with "Invalid query syntax".

Parentheses for Grouping
^^^^^^^^^^^^^^^^^^^^^^^^

Use parentheses to control evaluation order:

.. code-block:: console

   $ fae . -r find '(.temp > 300 and .pressure < 100) or .override == true'
   $ fae . -r find \( .temp \> 300 and .pressure \< 100 \) or .override == true

Performance Considerations
--------------------------

``find`` searches the stored metadata and never reads your data files, so it
works whether or not the files are present. For large repositories:

1. Search from the most specific directory you can rather than the
   repository root.
2. Build the find cache, below.
3. Ship a dataset's ``.fae`` directory separately from its data, so others
   can search it before downloading anything.

.. _find-cache:

The find cache
^^^^^^^^^^^^^^

The find cache lets ``find`` skip metadata that cannot possibly match a
query, which saves most of the reading on a large repository. It only ever
affects speed, never results:

* **It is built only when you ask.** No other command builds or updates it.
* **Any change to metadata makes it stale** until you rebuild it.
* **A stale or missing cache is simply not used.** ``find`` falls back to
  reading all the metadata, and returns exactly what it would have returned
  with a fresh cache.

So it pays off for repositories that are searched often and changed rarely,
such as a published dataset: rebuild it after a batch of changes.

.. code-block:: console

   $ fae cache build              # build or rebuild it
   $ fae cache status             # fresh or stale, and why; changes nothing
   $ fae cache clear              # remove it

``fae cache status`` checks the cache against every metadata file:

.. code-block:: console

   $ fae cache status

   Find cache
       state          stale
       changed        1 added
       ...
                      run `fae cache build` to rebuild it

``fae status`` also reports when the cache is stale. The same commands manage
the tab-completion cache (see :doc:`../../user_guide/completion`), which grows
as you set keys and is pruned only by ``fae cache build``; ``fae cache build find`` or ``fae cache build
tab-completion`` acts on one of them.

To turn the cache off, set ``find_cache.enabled`` to ``false`` or
``FAE_FIND_CACHE=0`` (see :ref:`settings-precedence`).

.. The find cache section is asserted by fae/tests/test_find_cache_staleness.py
   (writes, new and deleted files, git-style recreate and mapping changes make
   it stale; reads do not; status verifies), test_find_cache_equivalence.py
   (cached and uncached results agree exactly; the cache narrows the corpus;
   FAE_FIND_CACHE=0 disables it) and fae_test_suite/tests/find group 27.
   Sample output from a real run on 2026-10-02.

.. _examples_find:

Find Examples
-------------

Examples generated from the ``find`` test suite.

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