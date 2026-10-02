MV
==

Files are moved with the ordinary ``mv`` command. When the FAE background
daemon is running on the machine where the move happens, it carries the
file's metadata to the new path, within a repository or between repositories.
Moves made while no daemon is watching are not tracked.

See :ref:`move-matching` for how the daemon recognises a moved file, and
`Background Daemon <../../user_guide/daemon.html>`_ for running it.


.. _examples_mv:

Mv Examples
-----------

Examples demonstrating the ``mv`` command functionality.

.. toctree::
   :maxdepth: 2

   group_1