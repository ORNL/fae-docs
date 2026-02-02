.. _examples_set_get_group_21:

Type Coercion and Preservation
==============================

Tests that data types are correctly inferred and preserved.

DESIGN DECISIONS:

- Unquoted numbers become JSON numbers (42 not "42")
- Unquoted booleans become JSON booleans (true not "true")
- Quoted values stay as strings even if they look numeric ("00123")
- Types are preserved through set/get cycles
- No automatic type conversion on retrieval

Type fidelity is critical. The difference between 42 (number) and "42"
(string) matters for queries and comparisons. Users control the type
through their input syntax.


.. _example_set_get_test_21_1:

Number stored as number type
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Verify numbers are stored as numeric type, not string

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_21_1``.


.. _example_set_get_test_21_2:

Boolean stored as boolean type
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Verify booleans are stored as boolean type, not string

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_21_2``.


.. _example_set_get_test_21_3:

String preserved (zip code)
~~~~~~~~~~~~~~~~~~~~~~~~~~~

Verify quoted string stays as string even if numeric-looking

**Set metadata:**

.. code-block:: console

   $ fae "types.txt" set 'zip="00123"'

**Get metadata:**

.. code-block:: console

   $ fae "types.txt" get "zip"
   "00123"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_21_3``.

