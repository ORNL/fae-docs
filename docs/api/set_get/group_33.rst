.. _examples_set_get_group_33:

Bracket Notation Required for Arrays
====================================

Tests that array elements can only be reached with [N] bracket notation, and
that plain dot notation does NOT silently descend into an array.

Given metadata { "people": [ { "name": "bob" } ] }:

DESIGN DECISIONS:

- 'get .people.name' must return nothing. 'people' is an array, not an
  object, so the segment 'name' has no meaning on it. Dot notation must not
  implicitly iterate or index into arrays; doing so would hide the real
  shape of the data from the user and make '.people.name' ambiguous when
  the array holds more than one element.

- 'get .people[0].name' is the correct way to reach the value and must
  return "bob".

- 'Nothing returned' is satisfied by either empty output or JSON null,
  matching how a missing key is reported.


.. _example_set_get_test_33_1:

Dot notation does not index into array
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

With people=[{"name": "bob"}], 'get .people.name' returns nothing because 'people' is an array and no bracket index was given

**Set metadata:**

.. code-block:: console

   $ fae "bracket_notation.txt" set 'people=[{"name": "bob"}]'

**Get metadata:**

.. code-block:: console

   $ fae "bracket_notation.txt" get .people.name
   Nothing returned (empty or null)

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_33_1``.


.. _example_set_get_test_33_2:

Bracket notation indexes into array
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

With the same metadata, 'get .people[0].name' returns "bob"

**Get metadata:**

.. code-block:: console

   $ fae "bracket_notation.txt" get '.people[0].name'
   "bob"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_33_2``.

