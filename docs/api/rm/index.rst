RM
==

Removes metadata from a file: a single key, or all of it.

Syntax
^^^^^^

.. code-block:: console

   $ fae <file> rm <key>
   $ fae <file> rm

What it removes
^^^^^^^^^^^^^^^

``rm <key>`` removes one key path and everything beneath it. Keys use the same
dot and bracket notation as ``set`` and ``get`` (``experiment.temperature``,
``colors[0]``, ``colors[-1]``). Removing the last child of a nested key leaves
the parent as an empty object (``{"empty": {}}``); the parent key itself stays.

``rm`` with no key removes all of the file's metadata, and FAE stops tracking
the file.

Removing the last key
^^^^^^^^^^^^^^^^^^^^^

If ``rm <key>`` removes the only key the file had left, the file ends where
``rm`` with no key would: it is no longer tracked. FAE says so, because you
did not ask for it in so many words:

.. code-block:: console

   $ fae myfile.txt set name=apple
   $ fae myfile.txt rm name
   INFO myfile.txt: no metadata left, no longer tracked
   $ fae myfile.txt get
   ERROR myfile.txt: no metadata

A file that still has other keys stays tracked. Setting any key on the file
tracks it again.

Clearing orphaned metadata
^^^^^^^^^^^^^^^^^^^^^^^^^^

When a tracked file has been deleted, or moved somewhere FAE cannot follow,
``fae status`` reports its metadata as *orphaned*. If you no longer want that
metadata, remove it by the path it was recorded under. The file does not need
to exist:

.. code-block:: console

   $ fae gone.txt rm

What is left untouched
^^^^^^^^^^^^^^^^^^^^^^

``rm`` only changes metadata. The file on disk is never modified or deleted.

Keys written by an ingest plugin
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

A key an ingest plugin wrote to the file can be removed like any other, but
FAE warns that the next ``ingest`` will write it back. If that key was the
file's last, the file is untracked as above, and the next ``ingest`` tracks
it again.


.. _examples_rm:

Rm Examples
-----------

Examples generated from the ``rm`` test suite.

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