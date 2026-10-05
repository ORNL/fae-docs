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
   :caption: About

   user_guide/about

.. toctree::
   :maxdepth: 2
   :caption: Getting Started

   user_guide/installation
   user_guide/quickstart
   user_guide/concepts
   user_guide/architecture

.. toctree::
   :maxdepth: 3
   :caption: User Guide

   user_guide/basic_usage
   user_guide/completion
   user_guide/custom_plugins
   user_guide/daemon
   user_guide/status
   user_guide/sharing
   user_guide/subrepos
   user_guide/hpc

.. toctree::
   :maxdepth: 2
   :caption: Reference

   api/cli_reference
   api/configuration

.. toctree::
   :maxdepth: 2
   :caption: Design

   design/json_diagnosis

.. toctree::
   :maxdepth: 2
   :caption: Roadmap

   user_guide/roadmap

Indices and tables
==================

* :ref:`genindex`
* :ref:`search`
