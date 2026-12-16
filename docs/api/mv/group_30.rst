.. _examples_mv_group_30:

Explicit mv Without a Daemon
============================

Tests \`fae <path> mv <dest>\` on its own, with no daemon running.

DESIGN DECISIONS:

- The command moves the file and its metadata itself and prints nothing
- An existing destination file is refused without -f
- With -f the moved file's metadata replaces the destination's; a moved file
  with no metadata leaves the destination's in place, with a warning

- A move already made with plain mv is finished by naming both paths, once
  fae has checked that the destination is the file the metadata describes

- A refusal moves nothing (exit 1); a path that cannot be moved does not stop
  the others (exit 1)


.. _example_mv_test_30_1:

Rename a file
~~~~~~~~~~~~~

The metadata is at the new name, and nothing is left at the old one

**Set metadata:**

.. code-block:: console

   $ fae input.nw set 'method="dft"'

**Move metadata:**

.. code-block:: console

   $ fae input.nw mv input_v2.nw; echo "exit=$?"
   exit=0

**Command:**

.. code-block:: console

   $ fae input_v2.nw get
   {
       "method": "dft"
   }

**Command:**

.. code-block:: console

   $ fae input.nw get; echo "exit=$?"
   exit=3

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_30_1``.


.. _example_mv_test_30_2:

Move several files into a directory
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Each file keeps its own name and its own metadata

**Set metadata:**

.. code-block:: console

   $ fae a.h5 set 'run=1'

**Set metadata:**

.. code-block:: console

   $ fae b.h5 set 'run=2'

**Command:**

.. code-block:: console

   $ mkdir archive

**Move metadata:**

.. code-block:: console

   $ fae a.h5 b.h5 mv archive/

**Get metadata:**

.. code-block:: console

   $ fae archive/a.h5 get run
   1

**Get metadata:**

.. code-block:: console

   $ fae archive/b.h5 get run
   2

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_30_2``.


.. _example_mv_test_30_3:

Move the paths read from standard input
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

The files that find selects are moved together, in one command

**Find files:**

.. code-block:: console

   $ fae . -r find 'status == "done"' | fae - mv finished/

**Command:**

.. code-block:: console

   $ ls finished
   a.h5
   c.h5

**Get metadata:**

.. code-block:: console

   $ fae finished/a.h5 get status
   "done"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_30_3``.


.. _example_mv_test_30_4:

Move a directory
~~~~~~~~~~~~~~~~

The metadata of every tracked path below the directory goes with it

**Set metadata:**

.. code-block:: console

   $ fae batch/a.dat set 'n=1'

**Set metadata:**

.. code-block:: console

   $ fae batch/deep/b.dat set 'n=2'

**Move metadata:**

.. code-block:: console

   $ fae batch mv finished

**Get metadata:**

.. code-block:: console

   $ fae finished/a.dat get n
   1

**Get metadata:**

.. code-block:: console

   $ fae finished/deep/b.dat get n
   2

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_30_4``.


.. _example_mv_test_30_5:

Move a file to another repository
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

project2 is a different FAE repository; it now holds the file and its metadata

**Set metadata:**

.. code-block:: console

   $ fae results.csv set 'author="Jane"'

**Move metadata:**

.. code-block:: console

   $ fae results.csv mv ../project2/

**Get metadata:**

.. code-block:: console

   $ (cd ../project2 && fae results.csv get author)
   "Jane"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_30_5``.


.. _example_mv_test_30_6:

An existing destination is refused
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Both files, and their metadata, are left as they were

**Move metadata:**

.. code-block:: console

   $ fae new.csv mv results.csv; echo "exit=$?"
   ERROR results.csv already exists. Nothing was moved; use -f to overwrite it (its metadata is replaced too, if new.csv has any).
   exit=1

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_30_6``.


.. _example_mv_test_30_7:

Overwrite a file with -f
~~~~~~~~~~~~~~~~~~~~~~~~

The moved file's metadata replaces the destination's: the note key is gone

**Set metadata:**

.. code-block:: console

   $ fae results.csv set 'run=1'

**Set metadata:**

.. code-block:: console

   $ fae results.csv set 'note="first try"'

**Set metadata:**

.. code-block:: console

   $ fae new.csv set 'run=2'

**Move metadata:**

.. code-block:: console

   $ fae new.csv mv -f results.csv

**Command:**

.. code-block:: console

   $ fae results.csv get
   {
       "run": 2
   }

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_30_7``.


.. _example_mv_test_30_8:

Overwriting with a file that has no metadata warns
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

new.csv has no metadata, so results.csv keeps the metadata of its old contents

**Set metadata:**

.. code-block:: console

   $ fae results.csv set 'run=1'

**Move metadata:**

.. code-block:: console

   $ fae new.csv mv -f results.csv; echo "exit=$?"
   WARNING new.csv has no metadata, so results.csv keeps the metadata it had, which may not describe its new contents. `fae results.csv rm` removes it.
   exit=0

**Command:**

.. code-block:: console

   $ fae results.csv get
   {
       "run": 1
   }

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_30_8``.


.. _example_mv_test_30_9:

A plain mv without a daemon leaves the metadata behind
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

The new path has no metadata; fae status reports the old one as orphaned, and where the file may have gone

**Set metadata:**

.. code-block:: console

   $ fae data.csv set 'author="Jane"'

**Command:**

.. code-block:: console

   $ mv data.csv results/data.csv

**Get metadata:**

.. code-block:: console

   $ fae results/data.csv get author; echo "exit=$?"
   exit=3

**Command:**

.. code-block:: console

   $ fae status
   Repository
       run7
   Sharing
       declared   unshared
       effective  you only           in sync
   Daemon Service Health (<host>)
       STOPPED
   Metadata
       1 tracked, 0 present, 1 orphaned
   Cache
       absent — run `fae cache build` to create it
   Orphaned Metadata Detected
       data.csv
           possible move:  results/data.csv  (identical content)

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_30_9``.


.. _example_mv_test_30_10:

Finish a move made with plain mv
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

The file has already moved; naming its old and new paths moves the metadata

**Set metadata:**

.. code-block:: console

   $ fae data.csv set 'author="Jane"'

**Command:**

.. code-block:: console

   $ mv data.csv results/data.csv

**Move metadata:**

.. code-block:: console

   $ fae data.csv mv results/data.csv

**Get metadata:**

.. code-block:: console

   $ fae results/data.csv get author
   "Jane"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_30_10``.


.. _example_mv_test_30_11:

Finishing is refused when the file cannot be matched
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

results.csv is a copy that was then edited: neither the original file nor its content

**Set metadata:**

.. code-block:: console

   $ fae data.csv set 'author="Jane"'

**Command:**

.. code-block:: console

   $ cp data.csv results.csv

**Command:**

.. code-block:: console

   $ echo '1,2' >> results.csv

**Command:**

.. code-block:: console

   $ rm data.csv

**Move metadata:**

.. code-block:: console

   $ fae data.csv mv results.csv; echo "exit=$?"
   ERROR data.csv does not exist, and fae cannot tell that results.csv is what its metadata describes (not matched: results.csv). Nothing was moved; use -f if it is.
   exit=1

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_30_11``.


.. _example_mv_test_30_12:

A destination outside every repository is refused
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

scratch is in no FAE repository, so the metadata could not follow

**Move metadata:**

.. code-block:: console

   $ fae results.csv mv ../scratch/; echo "exit=$?"
   ERROR scratch/results.csv is outside every fae repository, so the metadata of results.csv could not follow it. Nothing was moved. Use mv to move it without its metadata (`fae results.csv rm` first if the metadata should not be left behind).
   exit=1

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_30_12``.


.. _example_mv_test_30_13:

A directory that is not empty is not replaced
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

archive already holds a batch directory with a file in it

**Move metadata:**

.. code-block:: console

   $ fae batch mv archive/; echo "exit=$?"
   ERROR archive/batch is a directory that is not empty.
   exit=1

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_30_13``.


.. _example_mv_test_30_14:

One path that cannot be moved does not stop the others
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

locked is a read-only directory, so a.dat cannot leave it; b.dat is moved with its metadata

**Set metadata:**

.. code-block:: console

   $ fae locked/a.dat set 'n=1'

**Set metadata:**

.. code-block:: console

   $ fae b.dat set 'n=2'

**Command:**

.. code-block:: console

   $ chmod a-w locked

**Move metadata:**

.. code-block:: console

   $ fae locked/a.dat b.dat mv archive/; echo "exit=$?"
   ERROR locked/a.dat could not be moved to archive/a.dat: Permission denied.
   exit=1

**Get metadata:**

.. code-block:: console

   $ fae archive/b.dat get n
   2

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_30_14``.

