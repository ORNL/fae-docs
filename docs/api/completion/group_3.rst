.. _examples_completion_group_3:

Keys stay in their own repository
=================================

THE INVARIANT: a key path is recorded only in the repository that owns the
file it came from.

This is a disclosure rule, not a tidiness one. Metadata lands in the closest
.fae, so writing to a file inside a child puts the document in the child --
but the completion key cache is opened once, from the repository containing
the working directory, so the KEY NAMES are filed in the parent instead.

.fae/fae-cache.keys carries the repository's policy mode: 0660 under a 2770
parent. So every member of the parent's group can read the vocabulary of a
child they are not permitted to know exists. The manifest goes to the
trouble of refusing to name a private child; the key cache publishes what is
in it anyway.

Each assertion has a positive control. 'The key is not in the parent's
cache' would pass just as happily against a cache file that was empty or
missing, which is why the parent's own key is checked in the same breath.


.. _example_completion_test_3_0:

The write actually landed (guard)
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Checked: test\_output\_contains: raven

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_0``.


.. _example_completion_test_3_1:

The child records the key it was given
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Checked: test\_file\_contains private\_child/.fae/fae-cache.keys: classified.codename

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_1``.


.. _example_completion_test_3_2:

The parent does NOT record a private child's key
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Checked: test\_file\_not\_contains .fae/fae-cache.keys: classified.codename

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_2``.


.. _example_completion_test_3_3:

The parent still records its own key (positive control)
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Checked: test\_file\_contains .fae/fae-cache.keys: parentkey

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_3``.


.. _example_completion_test_3_4:

A recorded child keeps its own keys
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Checked: test\_file\_contains open\_child/.fae/fae-cache.keys: shipping.carrier

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_4``.


.. _example_completion_test_3_5:

The parent does NOT record a recorded child's key
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Checked: test\_file\_not\_contains .fae/fae-cache.keys: shipping.carrier

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_5``.


.. _example_completion_test_3_6:

A key set inside the child stays there
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Checked: test\_file\_contains private\_child/.fae/fae-cache.keys: operation.name

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_6``.


.. _example_completion_test_3_7:

A key set inside the child does not reach the parent
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Checked: test\_file\_not\_contains .fae/fae-cache.keys: operation.name

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_3_7``.

