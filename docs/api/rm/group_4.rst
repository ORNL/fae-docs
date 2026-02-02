.. _examples_rm_group_4:

Edge Cases and Mixed Types
==========================

Tests removal operations on arrays containing mixed data types.

DESIGN DECISIONS:

- Arrays can contain any mix of JSON types: strings, numbers, booleans, null
- Removal by index works regardless of element type
- Type is preserved for remaining elements after removal
- Removing a boolean from an array of booleans works
- Removing null from an array works
- The type of surrounding elements doesn't affect the removal operation

JSON's type flexibility is fully supported. A metadata field like 'history'
might contain strings, timestamps, and null values all in one array.


.. _example_rm_test_4_1:

Remove from mixed-type array
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Remove string element from array containing mixed types

**Command:**

.. code-block:: console

   $ (cd "rm_attr_test_dir" && fae "fruits.txt" get)
   Expected:
   {"mixed":[1,true,null]}
   Actual:
   {"mixed":[1,true,null]}

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_4_1``.


.. _example_rm_test_4_2:

Remove boolean from array
~~~~~~~~~~~~~~~~~~~~~~~~~

Remove false value from array of booleans

**Command:**

.. code-block:: console

   $ (cd "rm_attr_test_dir" && fae "fruits.txt" get)
   Expected:
   {"flags":[true,true]}
   Actual:
   {"flags":[true,true]}

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_4_2``.


.. _example_rm_test_4_3:

Remove null from array
~~~~~~~~~~~~~~~~~~~~~~

Remove null value from array

**Command:**

.. code-block:: console

   $ (cd "rm_attr_test_dir" && fae "fruits.txt" get)
   Expected:
   {"values":[1,3]}
   Actual:
   {"values":[1,3]}

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_4_3``.

