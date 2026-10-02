Core Concepts
=============

FAE (File Attribute Extensions) is a lightweight, Python-based command-line tool and background daemon for managing file metadata on POSIX filesystems. It operates entirely locally without network dependencies, making it suitable for secure or air-gapped HPC environments.

→ See `About <about.html>`_ for background on the project and its goals.

Decoupled Metadata
------------------

Traditional metadata tools (ExifTool, eyeD3, kid3-cli) embed metadata within files. FAE stores metadata separately in a ``.fae`` directory alongside your data.

**Why decouple metadata from files?**

- **Format agnostic**: Works with any file format, including custom scientific codes with no metadata support
- **Domain agnostic**: No assumptions about scientific discipline or metadata schema
- **Fast queries**: Metadata can be searched without reading large data files
- **Scalable**: At petabyte scale, scanning embedded metadata becomes untenable
- **Versionable**: Metadata can be tracked in git separately from large data files
- **Transparent**: All metadata is stored as human-readable JSON—no special tooling required to inspect or parse

**Tradeoffs to understand:**

- Metadata does not travel with files automatically when copied outside a FAE repository
- Orphaned metadata can occur if the daemon isn't running during file moves, or if files are moved outside the repository (detected by ``fae status``)

Repository Structure
--------------------

FAE uses a two-tier architecture inspired by distributed version control systems:

**Local Repository** (``.fae/``)

Created in each directory tree where you want to track metadata. Contains:

- A mapping file associating filesystem paths with FAE's internal UUIDs
- JSON metadata files (one per tracked file), separated into user-defined and FAE-internal metadata
- A fae-cache.keys cache file for fast queries (non-versioned, regenerable)
- Installed plugins for domain-specific metadata ingestion

**Global Configuration** (``~/.fae-global/``)

Stores host-wide state: a per-host daemon lock file (which also carries the
running daemon's manifest — pid, version, heartbeat), a daemon log file, and
a registry of repositories the daemon is watching, guarded by its own lock file.

Both tiers use human-readable formats (JSON, plain text) that can be inspected without FAE tooling. The repo level .fae directory has been designed with compatibility with git versioning in mind.

→ See `Configuration <../api/configuration.html>`_ for the complete directory layout and file format specifications.

File Identification and Tracking
--------------------------------

FAE associates metadata with files using UUIDs stored in a mapping file. How files are identified depends on context:

**For stationary files**: Identification is based on relative path within the repository.

**For moved files**: The daemon uses multiple signals to track identity across moves:

- Content hash (SHA256) for files with content
- Filename matching for empty files
- Hash of immediate children for directories
- Inode comparison when available

**When files are modified**: Changing a file's contents does not affect its metadata association—only the stored hash is updated.

**Limitations**: Cross-filesystem moves of empty files or directories rely solely on name matching, which can produce incorrect associations. See `Roadmap <roadmap.html>`_ for planned improvements using extended attributes.

Background Daemon
-----------------

FAE includes a background daemon that monitors filesystem events using the observer pattern. It automatically detects file moves made with standard POSIX commands (``mv``) and updates metadata associations without manual intervention.

The ``fae setup`` command configures the daemon to start automatically. Use ``fae status`` to detect orphaned metadata and check daemon health (``fae daemon status`` is also available).

→ See `Background Daemon <daemon.html>`_ for details on how the daemon works, supported events, and troubleshooting.

Concurrency
-----------

FAE uses ``fcntl`` locking on files within the ``.fae`` directory. Other processes accessing the same repository must respect these locks to avoid conflicts.

Metadata Queries
----------------

FAE supports complex queries over metadata using a jq like syntax:

.. code-block:: console

   $ fae . -r find '.model.convergence < 1.0e-4 and .scf.method == "b3lyp"'

**Query features:**

- Dot and bracket notation for nested keys (``.model.parameters.basis``)
- Comparison operators (``<``, ``>``, ``==``, ``!=``, etc.)
- Logical operators (``and``, ``or``); there is no ``not`` operator yet (see :doc:`../api/find/index`)
- Parentheses for grouping
- Named bind parameters for complex list/array operations

**Key caching**: FAE caches metadata keys as they're used, enabling tab completion. Consistent key naming improves both discoverability and query effectiveness.

**Offline search**: The ``find`` command works even when the referenced data files are not present on the local filesystem. This enables a workflow where users download only the ``.fae`` repository from a large published dataset, query it locally to identify files of interest, and selectively download only what they need.

Plugin Architecture
-------------------

FAE supports modular plugins for domain-specific metadata extraction. Plugins are installed per-repository in ``.fae/plugins/ingest/<name>/`` and can:

- Parse intrinsic parameters from domain-specific file formats
- Extract environmental context automatically
- Incorporate AI-driven classification

.. code-block:: console

   $ fae plugin install <path-to-plugin>
   $ fae *.nwout -r ingest

Plugins run in isolated virtual environments and are configured via a ``plugin.json`` manifest specifying supported file extensions and dependencies.

Global plugin installation is not currently supported—each repository maintains its own plugin set.

→ See `Configuration <../api/configuration.html>`_ for plugin structure and configuration details.

Integration with OLCF Ecosystem
-------------------------------

FAE complements existing OLCF data management systems, providing the local, network-independent layer they lack:

.. list-table::
   :header-rows: 1
   :widths: 20 40 40

   * - System
     - Role
     - FAE Integration
   * - **DataFlow**
     - Browser-based gateway for data transfer from isolated systems
     - Provides ingestion pathway; FAE annotates data once transferred
   * - **DataFed**
     - Federated data management with access control
     - Manages curated data; FAE provides local metadata layer
   * - **Constellation**
     - Data publishing platform
     - Datasets can include ``.fae`` repositories, enabling metadata search before download

→ See `About <about.html>`_ for more on how these systems work together.
