Core Concepts
=============

FAE is built around several key concepts that distinguish it from other metadata management tools.

Decoupled Metadata
------------------

Unlike tools that embed metadata within files (like ExifTool), FAE stores metadata separately in a ``.fae`` directory. This approach provides several advantages:

* **Format agnostic**: Works with any file format, including custom scientific codes
* **Fast queries**: No need to read through large data files to access metadata
* **Scalable**: At petabyte scale, searching embedded metadata becomes untenable

Repository Structure
--------------------

FAE uses a two-tier storage architecture inspired by distributed version control systems:

**Local Repository** (``.fae/``)
   Created in each working directory, stores metadata and file associations for that directory tree.

**Global Configuration** (``~/.fae-global/``)
   Stores user-wide settings, cached keys for tab completion, and plugin configurations.

Metadata Storage Format
-----------------------

Metadata is stored as JSON files, which provides:

* Easy integration with Python workflows
* Human-readable format for debugging
* Compatibility with git for versioning metadata separately from large data files

Observer Pattern
----------------

FAE's background service implements the observer pattern to monitor filesystem events:

* File moves are detected automatically
* Metadata associations are preserved without manual intervention
* Works with standard POSIX commands (``mv``, ``cp``, etc.)

Plugin Architecture
-------------------

FAE supports modular plugins for domain-specific metadata ingestion:

* Plugins can extract intrinsic parameters from data files
* AI-driven plugins can classify datasets automatically
* Users can write custom plugins for their specific workflows

Integration with OLCF Ecosystem
-------------------------------

FAE is designed to complement existing OLCF data management systems:

* **DataFed**: Federated scientific data management with fine-grained access control
* **Constellation**: Data publishing platform for curated datasets
* **DataFlow**: Automated data movement and ingestion triggers
