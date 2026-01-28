Plugins
=======

FAE supports a modular plugin architecture for domain-specific metadata ingestion.

Plugin System Overview
----------------------

Plugins allow FAE to automatically extract metadata from files based on their format
or scientific domain. This is particularly valuable for:

* High-throughput environments where manual metadata entry is impractical
* Domain-specific file formats with rich embedded information
* AI-driven metadata classification and augmentation

Managing Plugins
----------------

Installing Plugins
^^^^^^^^^^^^^^^^^^

Install a plugin from a local path:

.. code-block:: bash

   fae plugin install /path/to/plugin

Install from a Git repository:

.. code-block:: bash

   fae plugin install https://github.com/user/fae-plugin-chemistry.git

Listing Plugins
^^^^^^^^^^^^^^^

.. code-block:: bash

   fae plugin list

Removing Plugins
^^^^^^^^^^^^^^^^

.. code-block:: bash

   fae plugin remove <plugin_name>

Using Plugins
-------------

The ``ingest`` Command
^^^^^^^^^^^^^^^^^^^^^^

Once a plugin is installed, use the ``ingest`` command to extract metadata:

.. code-block:: bash

   fae <file_pattern> ingest

Recursive ingestion:

.. code-block:: bash

   fae *.nw -r ingest

Specifying a Plugin
^^^^^^^^^^^^^^^^^^^

If multiple plugins can handle a file type, specify which to use:

.. code-block:: bash

   fae data.h5 ingest --plugin hdf5_extractor

Writing Plugins
---------------

Plugins are Python modules that implement the FAE plugin interface.

Plugin Structure
^^^^^^^^^^^^^^^^

.. code-block:: text

   my_plugin/
   ├── __init__.py
   ├── plugin.py
   ├── requirements.txt
   └── fae_plugin.yaml

Configuration File
^^^^^^^^^^^^^^^^^^

The ``fae_plugin.yaml`` file defines plugin metadata:

.. code-block:: yaml

   name: my_domain_plugin
   version: 1.0.0
   description: Extract metadata from My Domain files
   author: Your Name
   
   # File patterns this plugin handles
   patterns:
     - "*.mydomain"
     - "*.md5"
   
   # Dependencies
   dependencies:
     - numpy>=1.20
     - h5py

Plugin Interface
^^^^^^^^^^^^^^^^

Implement the ``FaePlugin`` base class:

.. code-block:: python

   from fae.plugins import FaePlugin, MetadataResult
   
   class MyDomainPlugin(FaePlugin):
       """Plugin for extracting metadata from My Domain files."""
       
       def can_handle(self, filepath: str) -> bool:
           """Return True if this plugin can process the file."""
           return filepath.endswith('.mydomain')
       
       def extract(self, filepath: str) -> MetadataResult:
           """Extract metadata from the file."""
           # Your extraction logic here
           metadata = {
               'format': 'mydomain',
               'version': self._detect_version(filepath),
               'parameters': self._extract_params(filepath),
           }
           return MetadataResult(metadata=metadata)

AI-Driven Plugins
-----------------

Plugins can incorporate AI/ML models for intelligent metadata extraction:

.. code-block:: python

   from fae.plugins import FaePlugin, MetadataResult
   import torch
   
   class AIClassifierPlugin(FaePlugin):
       def __init__(self):
           self.model = torch.load('classifier.pt')
       
       def extract(self, filepath: str) -> MetadataResult:
           # Use AI model to classify and extract metadata
           features = self._extract_features(filepath)
           classification = self.model.predict(features)
           
           return MetadataResult(metadata={
               'ai_classification': classification,
               'confidence': float(self.model.confidence),
           })

Example: NWChem Plugin
----------------------

A practical example extracting metadata from NWChem computational chemistry files:

.. code-block:: bash

   # Install the NWChem plugin
   fae plugin install /path/to/nwchem_plugin
   
   # Ingest metadata from all .nw files
   fae *.nw -r ingest
   
   # Query for specific computational results
   fae . -r find '.model.convergence < 1.0e-4 and .scf.method == "b3lyp"'
