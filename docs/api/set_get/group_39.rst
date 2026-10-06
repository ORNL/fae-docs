.. _examples_set_get_group_39:

Damaged Metadata Is Explained
=============================

When the metadata shard a file lives in will not parse, get and set name the
shard and where the parser stopped, rather than only saying the JSON is
malformed.

Metadata for many files is stored together in one shard, so one stray word
makes every file in it unreadable. The fixture is a.txt, b.txt and c.txt
sharing one shard, with a stray word typed into b.txt's entry.

DESIGN DECISIONS:

- get over several files reports each unreadable file on its own line --
  naming the shard and the position -- and carries on.

- set cannot write into a shard it cannot read, so it refuses, and the
  refusal shows the text at the fault and the file it is likely in.


.. _example_set_get_test_39_1:

get names the shard and position
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Each file in the damaged shard is reported naming the shard and where the parser stopped

**Get metadata:**

.. code-block:: console

   $ cd 'case-get' && fae . get x
   ERROR a.txt: Failed to deserialize user metadata, malformed json likely, in .fae/metadata/user/00000000.json: Expecting property name enclosed in double quotes at line 8, column 47
   ERROR b.txt: Failed to deserialize user metadata, malformed json likely, in .fae/metadata/user/00000000.json: Expecting property name enclosed in double quotes at line 8, column 47
   ERROR c.txt: Failed to deserialize user metadata, malformed json likely, in .fae/metadata/user/00000000.json: Expecting property name enclosed in double quotes at line 8, column 47
   Output contains expected substring

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_39_1``.


.. _example_set_get_test_39_2:

get reports every file and continues
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

All three files share the shard, so all three are reported; the command finishes

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_39_2``.


.. _example_set_get_test_39_3:

set refuses without a traceback
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Writing into a damaged shard is refused with a diagnostic, not a traceback

**Set metadata:**

.. code-block:: console

   $ cd 'case-set' && fae ./a.txt set 'y=2'
   Exit code: 1
   ERROR Failed to deserialize user metadata, malformed json likely, in .fae/metadata/user/00000000.json: Expecting property name enclosed in double quotes at line 8, column 47
       malformed JSON at line 8, column 47: Expecting property name enclosed in double quotes
           7 |     },
           8 |     "39d47953-5e70-445f-9115-ed76cb0e2893": { oops
             |                                               ^
       likely in: b.txt
   failed cleanly without a Python traceback

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_39_3``.


.. _example_set_get_test_39_4:

set explains the fault
~~~~~~~~~~~~~~~~~~~~~~

The refusal shows the text at the fault and the file it is likely in

**Set metadata:**

.. code-block:: console

   $ cd 'case-set' && fae ./a.txt set 'y=2'
   ERROR Failed to deserialize user metadata, malformed json likely, in .fae/metadata/user/00000000.json: Expecting property name enclosed in double quotes at line 8, column 47
       malformed JSON at line 8, column 47: Expecting property name enclosed in double quotes
           7 |     },
           8 |     "39d47953-5e70-445f-9115-ed76cb0e2893": { oops
             |                                               ^
       likely in: b.txt
   Output contains expected substring

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_39_4``.

