Plugins
=======

FAE supports a modular plugin architecture for domain-specific metadata ingestion.

Overview
--------

Plugins allow FAE to automatically extract metadata from files based on their format or scientific domain. This is particularly valuable for:

- High-throughput environments where manual metadata entry is impractical
- Domain-specific file formats with rich embedded information
- AI-driven metadata classification and augmentation

Plugins are installed per-repository. See `Configuration <../api/configuration.html>`_ for the directory structure and ``plugin.json`` specification.

Plugin Interface
----------------

A FAE plugin is an executable that accepts a file path as an argument and prints JSON metadata to stdout:

.. code-block:: console

   $ python3 ./bin/plugin.py /path/to/input.nw
   {
     "basis_set": {
       "spherical": true,
       "default": "aug-cc-pvdz"
     },
     "method": {
       "primary": "rimp2",
       "scf": {
         "type": "RHF",
         "max_iterations": 100,
         "threshold": "1e-7"
       }
     },
     "geometry": {
       "units": "angstrom",
       "num_atoms": 18,
       "elements": ["O", "H"]
     }
   }

That's the entire contract. FAE captures the JSON output and applies it as metadata.

Writing a Plugin
----------------

A FAE plugin consists of an executable that outputs JSON and a configuration file. Plugins are installed per-repository.

→ See `Configuration <../api/configuration.html>`_ for the complete directory structure and ``plugin.json`` specification.

The Executable
^^^^^^^^^^^^^^

Your ``plugin.py`` must:

1. Accept a file path as a command-line argument
2. Parse or analyze the file
3. Print valid JSON to stdout
4. Exit with code 0 on success, non-zero on failure

.. code-block:: python

   #!/usr/bin/env python3
   """Example plugin that extracts metadata from .example files."""

   import json
   import sys

   def extract_metadata(filepath):
       """Parse the file and return a metadata dictionary."""
       metadata = {}
       
       with open(filepath, 'r') as f:
           # Your parsing logic here
           content = f.read()
           metadata['line_count'] = len(content.splitlines())
           metadata['size_bytes'] = len(content)
       
       return metadata

   if __name__ == '__main__':
       if len(sys.argv) != 2:
           print("Usage: plugin.py <filepath>", file=sys.stderr)
           sys.exit(1)
       
       filepath = sys.argv[1]
       
       try:
           metadata = extract_metadata(filepath)
           print(json.dumps(metadata, indent=2))
       except Exception as e:
           print(f"Error: {e}", file=sys.stderr)
           sys.exit(1)

Dependencies
^^^^^^^^^^^^

List Python dependencies in ``requirements.txt``:

.. code-block:: text

   numpy>=1.20
   h5py

FAE creates an isolated virtual environment for each plugin during installation.

Installing Plugins
------------------

Plugins can be installed from multiple sources:

.. code-block:: console

   # From a local directory (where plugin.json is located)
   $ fae plugin install /path/to/my_plugin

   # From an archive
   $ fae plugin install /path/to/plugin.tar.gz
   $ fae plugin install /path/to/plugin.tar
   $ fae plugin install /path/to/plugin.zip

   # From a URL
   $ fae plugin install https://github.com/ORNL/fae-nwchem/archive/refs/tags/v0.0.0.zip

This copies the plugin to ``.fae/plugins/ingest/<name>/`` and creates the virtual environment.

Using Plugins
-------------

Basic Ingestion
^^^^^^^^^^^^^^^

Ingest metadata from files matching plugin rules:

.. code-block:: console

   $ fae *.nw -r ingest

FAE selects the appropriate plugin based on file extension.

Specifying a Plugin
^^^^^^^^^^^^^^^^^^^

Use ``--use`` to explicitly select a plugin:

.. code-block:: console

   $ fae ./datafile ingest --use my-example-plugin

Applying Metadata from Another File
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Use ``--from`` to extract metadata from one file and apply it to another:

.. code-block:: console

   $ fae ./target_file ingest --from ./source.nw

This is useful when you want to tag files that the plugin cannot directly parse (e.g., binary outputs) with metadata extracted from an associated input file.

Combine both flags to specify the plugin explicitly:

.. code-block:: console

   $ fae ./target_file ingest --from ./source.nw --use fae-nwchem

Ingestion Behavior
^^^^^^^^^^^^^^^^^^

Ingestion uses ``set`` semantics:

- Existing metadata keys are overwritten with new values
- Metadata keys not present in the ingested data are preserved
- Ingestion does not wipe existing metadata

AI-Driven Plugins
-----------------

Plugins can incorporate AI/ML models for intelligent metadata extraction. The interface remains the same—your plugin simply uses a model internally:

.. code-block:: python

   #!/usr/bin/env python3
   """AI-powered classification plugin."""

   import json
   import sys
   import torch

   def classify(filepath):
       model = torch.load('classifier.pt')
       features = extract_features(filepath)
       prediction = model.predict(features)
       
       return {
           'ai_classification': prediction,
           'confidence': float(model.confidence),
       }

   if __name__ == '__main__':
       filepath = sys.argv[1]
       print(json.dumps(classify(filepath), indent=2))

Example: NWChem Plugin
----------------------

A practical example extracting metadata from NWChem computational chemistry files:

.. code-block:: console

   $ fae plugin install /path/to/fae-nwchem

   $ fae *.nw -r ingest

   $ fae find . -r '.method.scf.type == "RHF" and .geometry.num_atoms > 10'
