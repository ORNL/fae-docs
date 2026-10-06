.. _examples_edit_group_4:

Damaged Shard
=============

Metadata for many files is stored together in one shard, so one stray word
makes every file in it unreadable -- including the one being edited.

DESIGN DECISIONS:

- edit cannot hand the editor a document it cannot read, so it refuses, and
  the editor is never opened

- The refusal says where the shard is broken and which file the fault is
  likely in, so the user knows what to fix; it used to be a Python traceback


.. _example_edit_test_4_1:

No traceback
~~~~~~~~~~~~

A damaged shard is a refusal, not a crash

**Command:**

.. code-block:: console

   $ cd 'repo' && fae ./a.txt edit; echo "exit=$?"
   ERROR Unable to read fae records from .fae/metadata/user/00000000.json
       malformed JSON at line 8, column 47: Expecting property name enclosed in double quotes
           7 |     },
           8 |     "aba18307-1f6f-45ae-8bcb-2e20e5b571a8": { oops
             |                                               ^
       likely in: b.txt
   exit=1
   Custom validation passed

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_4_1``.


.. _example_edit_test_4_2:

The refusal explains the damage
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Exit 1, with where the parser stopped and the file the fault is likely in

**Command:**

.. code-block:: console

   $ cd 'repo' && fae ./a.txt edit; echo "exit=$?"
   ERROR Unable to read fae records from .fae/metadata/user/00000000.json
       malformed JSON at line 8, column 47: Expecting property name enclosed in double quotes
           7 |     },
           8 |     "aba18307-1f6f-45ae-8bcb-2e20e5b571a8": { oops
             |                                               ^
       likely in: b.txt
   exit=1
   Custom validation passed

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_4_2``.


.. _example_edit_test_4_3:

The editor is never opened
~~~~~~~~~~~~~~~~~~~~~~~~~~

There is no document to hand it

**Command:**

.. code-block:: console

   $ true
   Custom validation passed

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_4_3``.

