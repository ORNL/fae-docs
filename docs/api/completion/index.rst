Tab Completion
==============

FAE completes metadata keys and values as you type, from a per-repository
cache. ``set`` and ``ingest`` add the keys and values they write; ``edit``
and ``rm`` do not change it, so keys added with ``edit`` are not offered, and
removed keys and values are still offered, until ``fae cache build`` rebuilds
it from the metadata. See :doc:`../../user_guide/completion` for setting it
up in your shell.

.. _examples_completion:

Completion Examples
-------------------

Examples generated from the ``completion`` test suite.

.. toctree::
   :maxdepth: 2

   group_1
   group_2
   group_3
   group_4
   group_5
   group_6