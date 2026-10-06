.. _examples_mv_group_23:

Directory Metadata (Metadata on Folders)
========================================

Tests that metadata can be attached to directories themselves, not just files,
and that this metadata is correctly transferred when directories are moved.

DESIGN DECISIONS:

- Directories can have metadata just like files
- Directory metadata is stored using the directory path as the key
- When a directory moves, its metadata moves along with it
- Directory metadata is independent of the metadata on files inside
- Empty directories can have metadata
- Nested directories can each have their own metadata

Directory metadata enables use cases like project-level tags, folder
classifications, or organizational metadata that applies to containers
rather than individual files.


.. _example_mv_test_23_1a:

Empty folder - metadata exists before move
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.1a Empty folder - metadata exists before move

**Command:**

.. code-block:: console

   $ fae repo_a/meta_folder_empty get
   (metadata present)
   23.1a Empty folder - metadata exists before move


.. _example_mv_test_23_1b:

Empty folder - metadata moved to destination
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.1b Empty folder - metadata moved to destination

**Command:**

.. code-block:: console

   $ fae repo_b/meta_folder_empty get
   (metadata present)
   23.1b Empty folder - metadata moved to destination


.. _example_mv_test_23_1c:

Empty folder - folder\_type preserved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.1c Empty folder - folder\_type preserved

**Get metadata:**

.. code-block:: console

   $ fae repo_b/meta_folder_empty get folder_type
   empty
   23.1c Empty folder - folder_type preserved


.. _example_mv_test_23_1d:

Empty folder - created\_by preserved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.1d Empty folder - created\_by preserved

**Get metadata:**

.. code-block:: console

   $ fae repo_b/meta_folder_empty get created_by
   test
   23.1d Empty folder - created_by preserved


.. _example_mv_test_23_1e:

Empty folder - metadata removed from source
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.1e Empty folder - metadata removed from source

**Command:**

.. code-block:: console

   $ fae repo_a/meta_folder_empty get
   (no metadata)
   23.1e Empty folder - metadata removed from source


.. _example_mv_test_23_2a:

Folder+files - folder metadata moved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.2a Folder+files - folder metadata moved

**Command:**

.. code-block:: console

   $ fae repo_b/meta_folder_with_files get
   (metadata present)
   23.2a Folder+files - folder metadata moved


.. _example_mv_test_23_2b:

Folder+files - folder\_id preserved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.2b Folder+files - folder\_id preserved

**Get metadata:**

.. code-block:: console

   $ fae repo_b/meta_folder_with_files get folder_id
   parent_123
   23.2b Folder+files - folder_id preserved


.. _example_mv_test_23_2c:

Folder+files - child1 metadata preserved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.2c Folder+files - child1 metadata preserved

**Get metadata:**

.. code-block:: console

   $ fae repo_b/meta_folder_with_files/child1.txt get file_id
   child_1
   23.2c Folder+files - child1 metadata preserved


.. _example_mv_test_23_2d:

Folder+files - child2 metadata preserved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.2d Folder+files - child2 metadata preserved

**Get metadata:**

.. code-block:: console

   $ fae repo_b/meta_folder_with_files/child2.txt get file_id
   child_2
   23.2d Folder+files - child2 metadata preserved


.. _example_mv_test_23_2e:

Folder+files - folder source cleaned
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.2e Folder+files - folder source cleaned

**Command:**

.. code-block:: console

   $ fae repo_a/meta_folder_with_files get
   (no metadata)
   23.2e Folder+files - folder source cleaned


.. _example_mv_test_23_3a:

Nested folders - root folder depth
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.3a Nested folders - root folder depth

**Get metadata:**

.. code-block:: console

   $ fae repo_b/nested_meta get depth
   0
   23.3a Nested folders - root folder depth


.. _example_mv_test_23_3b:

Nested folders - root folder name
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.3b Nested folders - root folder name

**Get metadata:**

.. code-block:: console

   $ fae repo_b/nested_meta get name
   root
   23.3b Nested folders - root folder name


.. _example_mv_test_23_3c:

Nested folders - level1 depth
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.3c Nested folders - level1 depth

**Get metadata:**

.. code-block:: console

   $ fae repo_b/nested_meta/level1 get depth
   1
   23.3c Nested folders - level1 depth


.. _example_mv_test_23_3d:

Nested folders - level1 name
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.3d Nested folders - level1 name

**Get metadata:**

.. code-block:: console

   $ fae repo_b/nested_meta/level1 get name
   level1
   23.3d Nested folders - level1 name


.. _example_mv_test_23_3e:

Nested folders - level2 depth
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.3e Nested folders - level2 depth

**Get metadata:**

.. code-block:: console

   $ fae repo_b/nested_meta/level1/level2 get depth
   2
   23.3e Nested folders - level2 depth


.. _example_mv_test_23_3f:

Nested folders - level2 name
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.3f Nested folders - level2 name

**Get metadata:**

.. code-block:: console

   $ fae repo_b/nested_meta/level1/level2 get name
   level2
   23.3f Nested folders - level2 name


.. _example_mv_test_23_3g:

Nested folders - deep file metadata
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.3g Nested folders - deep file metadata

**Get metadata:**

.. code-block:: console

   $ fae repo_b/nested_meta/level1/level2/deep_file.txt get file_depth
   2
   23.3g Nested folders - deep file metadata


.. _example_mv_test_23_4a:

Chain folder move A->B
~~~~~~~~~~~~~~~~~~~~~~

23.4a Chain folder move A->B

**Command:**

.. code-block:: console

   $ fae repo_b/chain_folder get
   (metadata present)
   23.4a Chain folder move A->B


.. _example_mv_test_23_4b:

Chain folder move B->C
~~~~~~~~~~~~~~~~~~~~~~

23.4b Chain folder move B->C

**Command:**

.. code-block:: console

   $ fae repo_c/chain_folder get
   (metadata present)
   23.4b Chain folder move B->C


.. _example_mv_test_23_4c:

Chain folder - origin preserved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.4c Chain folder - origin preserved

**Get metadata:**

.. code-block:: console

   $ fae repo_c/chain_folder get origin
   repo_a
   23.4c Chain folder - origin preserved


.. _example_mv_test_23_5a:

Folder to deep location - metadata moved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.5a Folder to deep location - metadata moved

**Command:**

.. code-block:: console

   $ fae repo_c/deep/nested/dir/shallow_meta_folder get
   (metadata present)
   23.5a Folder to deep location - metadata moved


.. _example_mv_test_23_5b:

Folder to deep location - value preserved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.5b Folder to deep location - value preserved

**Get metadata:**

.. code-block:: console

   $ fae repo_c/deep/nested/dir/shallow_meta_folder get original_location
   shallow
   23.5b Folder to deep location - value preserved


.. _example_mv_test_23_6a:

Folder+content - folder metadata
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.6a Folder+content - folder metadata

**Get metadata:**

.. code-block:: console

   $ fae repo_b/meta_folder_content get folder_has_content
   true
   23.6a Folder+content - folder metadata


.. _example_mv_test_23_6b:

Folder+content - file\_count
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.6b Folder+content - file\_count

**Get metadata:**

.. code-block:: console

   $ fae repo_b/meta_folder_content get file_count
   2
   23.6b Folder+content - file_count


.. _example_mv_test_23_6c:

Folder+content - text file metadata
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.6c Folder+content - text file metadata

**Get metadata:**

.. code-block:: console

   $ fae repo_b/meta_folder_content/content.txt get type
   text
   23.6c Folder+content - text file metadata


.. _example_mv_test_23_6d:

Folder+content - json file metadata
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.6d Folder+content - json file metadata

**Get metadata:**

.. code-block:: console

   $ fae repo_b/meta_folder_content/data.json get type
   json
   23.6d Folder+content - json file metadata


.. _example_mv_test_23_6e:

Folder+content - file content preserved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.6e Folder+content - file content preserved


.. _example_mv_test_23_7a:

Folder with spaces - metadata moved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.7a Folder with spaces - metadata moved

**Command:**

.. code-block:: console

   $ fae repo_b/folder with spaces get
   (metadata present)
   23.7a Folder with spaces - metadata moved


.. _example_mv_test_23_7b:

Folder with spaces - value preserved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.7b Folder with spaces - value preserved

**Get metadata:**

.. code-block:: console

   $ fae repo_b/folder with spaces get has_spaces
   true
   23.7b Folder with spaces - value preserved


.. _example_mv_test_23_8a:

Hidden folder - metadata moved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.8a Hidden folder - metadata moved

**Command:**

.. code-block:: console

   $ fae repo_b/.hidden_folder get
   (metadata present)
   23.8a Hidden folder - metadata moved


.. _example_mv_test_23_8b:

Hidden folder - hidden value
~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.8b Hidden folder - hidden value

**Get metadata:**

.. code-block:: console

   $ fae repo_b/.hidden_folder get hidden
   true
   23.8b Hidden folder - hidden value


.. _example_mv_test_23_9a:

Internal folder move - metadata preserved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.9a Internal folder move - metadata preserved

**Command:**

.. code-block:: console

   $ fae repo_a/subdir/internal_meta_folder get
   (metadata present)
   23.9a Internal folder move - metadata preserved


.. _example_mv_test_23_9b:

Internal folder move - value correct
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.9b Internal folder move - value correct

**Get metadata:**

.. code-block:: console

   $ fae repo_a/subdir/internal_meta_folder get internal_move
   true
   23.9b Internal folder move - value correct


.. _example_mv_test_23_9c:

Internal folder move - source cleaned
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.9c Internal folder move - source cleaned

**Command:**

.. code-block:: console

   $ fae repo_a/internal_meta_folder get
   (no metadata)
   23.9c Internal folder move - source cleaned


.. _example_mv_test_23_10a:

Folder rename - metadata preserved
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.10a Folder rename - metadata preserved

**Command:**

.. code-block:: console

   $ fae repo_a/new_folder_name get
   (metadata present)
   23.10a Folder rename - metadata preserved


.. _example_mv_test_23_10b:

Folder rename - old name has no metadata
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

23.10b Folder rename - old name has no metadata

**Command:**

.. code-block:: console

   $ fae repo_a/original_folder_name get
   (no metadata)
   23.10b Folder rename - old name has no metadata


.. _example_mv_test_23_11:

Daemon alive after folder metadata operations
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

Check the daemon is running

**Command:**

.. code-block:: console

   $ fae daemon status
   23.11 Daemon alive after folder metadata operations

.. admonition:: Test Status
   :class: tip

   ✓ This example is verified by test ``test_23_11``.

