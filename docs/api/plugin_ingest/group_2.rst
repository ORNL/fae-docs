.. _examples_plugin_ingest_group_2:

Ingest through a plugin
=======================

reads a file that fae itself does not understand and
stores what a plugin makes of it. The plugin is chosen by the file's
extension unless --use names one, and --from redirects the reading: extract
from THAT file, attach the result to <path>.

Every assertion here goes through a real installed plugin and then reads the
result back with , because a plugin that ran and a plugin whose output
was stored are different claims, and only the second one matters.

What is stored is the plugin's document at the TOP LEVEL, exactly as if the
keys had been set by hand -- an extracted value is read back as <key>. Which
plugin, at which version, produced them is fae's own record, not the user's
document: \`get --all\` shows it as "ingest": ["fae\_testplug 0.1.0"].
Group 4 covers what that record is for.


.. _example_plugin_ingest_test_2_1:

A supported file is ingested
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Checked: test\_output\_contains: sample.tlog

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_2_1``.


.. _example_plugin_ingest_test_2_2:

The inferred plugin is named
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Checked: test\_output\_contains: fae\_testplug

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_2_2``.


.. _example_plugin_ingest_test_2_3:

An extracted value is stored at the top level
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

2.3 An extracted value is stored at the top level

**Get metadata:**

.. code-block:: console

   $ fae repo/sample.tlog get temperature
   300
   2.3 An extracted value is stored at the top level


.. _example_plugin_ingest_test_2_4:

Every extracted key is stored
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

2.4 Every extracted key is stored

**Get metadata:**

.. code-block:: console

   $ fae repo/sample.tlog get run_id
   alpha
   2.4 Every extracted key is stored


.. _example_plugin_ingest_test_2_5:

The plugin's own fields are stored
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

2.5 The plugin's own fields are stored

**Get metadata:**

.. code-block:: console

   $ fae repo/sample.tlog get source
   test-plugin
   2.5 The plugin's own fields are stored


.. _example_plugin_ingest_test_2_5a:

The record names the plugin and its version
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Checked: test\_string\_equal: fae\_testplug 0.1.0

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_2_5a``.


.. _example_plugin_ingest_test_2_6:

--use names the plugin to run
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Checked: test\_output\_contains: fae\_testplug

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_2_6``.


.. _example_plugin_ingest_test_2_7:

--use stores what the plugin produced
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

2.7 --use stores what the plugin produced

**Get metadata:**

.. code-block:: console

   $ fae repo/explicit.tlog get temperature
   400
   2.7 --use stores what the plugin produced


.. _example_plugin_ingest_test_2_8:

An unrecognised file is reported as skipped
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Checked: test\_output\_contains: Skipped, no plugin claims these extensions

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_2_8``.


.. _example_plugin_ingest_test_2_9:

An unrecognised file gains no metadata
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

2.9 An unrecognised file gains no metadata

**Command:**

.. code-block:: console

   $ fae repo/note.txt get
   (no metadata)
   2.9 An unrecognised file gains no metadata


.. _example_plugin_ingest_test_2_10:

--from attaches the source's metadata to the target
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

2.10 --from attaches the source's metadata to the target

**Get metadata:**

.. code-block:: console

   $ fae repo/target.bin get origin
   lab7
   2.10 --from attaches the source's metadata to the target


.. _example_plugin_ingest_test_2_11:

--from leaves the source itself untouched
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

2.11 --from leaves the source itself untouched

**Command:**

.. code-block:: console

   $ fae repo/source.tlog get
   (no metadata)
   2.11 --from leaves the source itself untouched


.. _example_plugin_ingest_test_2_12:

Ingested keys reach the completion cache
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Checked: test\_file\_contains repo/.fae/fae-cache.keys: temperature

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_2_12``.

