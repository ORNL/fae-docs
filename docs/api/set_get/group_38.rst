.. _examples_set_get_group_38:

Group 38
========

.. _example_set_get_test_38_1:

Recursive set writes every filesystem file
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Set metadata recursively on the directory tree

**Set metadata:**

.. code-block:: console

   $ fae "recursive" -r set 'recursive=true'
   (Command succeeded)
   Command succeeded

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_38_1``.


.. _example_set_get_test_38_2:

Recursive get reads all mapped descendants
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Get recursively returns metadata for every nested file

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_38_2``.

