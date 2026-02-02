.. _examples_set_get_group_1:

Basic String Values
===================

Tests fundamental string storage and retrieval operations, which form the
foundation of fae's metadata system.

DESIGN DECISIONS:

- Strings must be quoted with double quotes to distinguish from identifiers
- Spaces within quoted strings are preserved exactly
- Empty strings are valid and distinct from null/missing
- Special characters (!@#$%^&\*) are allowed within quoted strings
- Escaped quotes (\\") allow quotes within string values
- Overwriting an existing key replaces the value completely (no merge)

The quoting requirement is intentional: it makes the syntax unambiguous and
allows for future expansion of the expression language without breaking
backward compatibility. Unquoted values are interpreted as numbers, booleans,
or identifiers depending on their content.


.. _example_set_get_test_1_1:

Simple string assignment
~~~~~~~~~~~~~~~~~~~~~~~~

Set and retrieve a simple string value

**Set metadata:**

.. code-block:: console

   $ fae "basic_strings.txt" set 'name="apple"'

**Get metadata:**

.. code-block:: console

   $ fae "basic_strings.txt" get "name"
   "apple"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_1``.


.. _example_set_get_test_1_2:

String with spaces
~~~~~~~~~~~~~~~~~~

Set and retrieve a string containing spaces

**Set metadata:**

.. code-block:: console

   $ fae "basic_strings.txt" set 'description="a red delicious apple"'

**Get metadata:**

.. code-block:: console

   $ fae "basic_strings.txt" get "description"
   "a red delicious apple"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_2``.


.. _example_set_get_test_1_3:

Empty string
~~~~~~~~~~~~

Set and retrieve an empty string value

**Set metadata:**

.. code-block:: console

   $ fae "basic_strings.txt" set 'empty=""'

**Get metadata:**

.. code-block:: console

   $ fae "basic_strings.txt" get "empty"
   ""

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_3``.


.. _example_set_get_test_1_4:

String with special characters
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Set and retrieve a string with special characters

**Set metadata:**

.. code-block:: console

   $ fae "basic_strings.txt" set 'special="hello! @#$%^&*()"'

**Get metadata:**

.. code-block:: console

   $ fae "basic_strings.txt" get "special"
   "hello! @#$%^&*()"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_4``.


.. _example_set_get_test_1_5:

String with escaped quotes
~~~~~~~~~~~~~~~~~~~~~~~~~~

Set and retrieve a string containing escaped quotes

**Set metadata:**

.. code-block:: console

   $ fae "basic_strings.txt" set 'quoted="she said \"hello\""'

**Get metadata:**

.. code-block:: console

   $ fae "basic_strings.txt" get "quoted"
   "she said \"hello\""

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_5``.


.. _example_set_get_test_1_6:

Overwrite existing value
~~~~~~~~~~~~~~~~~~~~~~~~

Overwrite an existing string value with a new value

**Set metadata:**

.. code-block:: console

   $ fae "basic_strings.txt" set 'name="banana"'

**Get metadata:**

.. code-block:: console

   $ fae "basic_strings.txt" get "name"
   "banana"

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_1_6``.

