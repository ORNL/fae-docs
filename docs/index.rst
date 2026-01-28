FAE Documentation
=================

**FAE** (File Attribute Extension) is a lightweight, Python-based command-line tool and background service for local metadata management on POSIX filesystems.

Developed at the Oak Ridge Leadership Computing Facility (OLCF), FAE addresses critical gaps in scientific data management by providing:

* **Local metadata management** without network dependencies
* **Automated file observation** via a background service
* **Plugin architecture** for domain-specific metadata ingestion
* **Sophisticated query capabilities** for metadata search

FAE complements existing systems like *Constellation* (data publishing) and *DataFed* (federated data management) to create a comprehensive ecosystem for managing scientific data throughout its lifecycle.

.. toctree::
   :maxdepth: 2
   :caption: Getting Started

   user_guide/installation
   user_guide/quickstart
   user_guide/concepts

.. toctree::
   :maxdepth: 2
   :caption: User Guide

   user_guide/basic_usage
   user_guide/metadata_operations
   user_guide/queries
   user_guide/plugins
   user_guide/background_service

.. toctree::
   :maxdepth: 3
   :caption: Examples

   examples/index

.. toctree::
   :maxdepth: 2
   :caption: Integration

   user_guide/datafed_integration
   user_guide/constellation_integration

.. toctree::
   :maxdepth: 2
   :caption: Reference

   api/cli_reference
   api/configuration

Indices and tables
==================

* :ref:`genindex`
* :ref:`search`
