DataFed Integration
===================

FAE integrates with `DataFed <https://datafed.ornl.gov>`_, the federated scientific
data management system developed at ORNL, to provide seamless metadata management
across local and federated environments.

Overview
--------

While DataFed excels at cross-organizational data management with fine-grained access
control and schema validation, FAE provides local metadata management without network
dependencies. Together, they form a comprehensive solution:

* **FAE**: Local, offline metadata management during active research
* **DataFed**: Collaborative data management with access control and federation

Workflow Integration
--------------------

Typical Research Workflow
^^^^^^^^^^^^^^^^^^^^^^^^^

1. **Data Generation**: Experiments generate data files on local HPC storage

2. **Local Metadata Capture**: FAE captures metadata locally without network overhead

   .. code-block:: bash

      fae simulation_001.h5 set 'experiment.name="thermal_analysis"'
      fae simulation_001.h5 set 'experiment.params.temperature=450'
      fae simulation_001.h5 set 'status="in_progress"'

3. **Iterative Analysis**: As analysis progresses, metadata evolves with the data

   .. code-block:: bash

      fae simulation_001.h5 set 'status="validated"'
      fae simulation_001.h5 set 'analysis.rmse=0.0023'

4. **Export to DataFed**: When ready for collaboration, export metadata to DataFed

   .. code-block:: bash

      fae export --format datafed simulation_001.h5 > metadata.json
      datafed put simulation_001.h5 --metadata metadata.json

Exporting Metadata
------------------

FAE can export metadata in DataFed-compatible JSON format:

.. code-block:: console

   # Export single file metadata
   fae export --format datafed myfile.h5
   
   # Export directory metadata
   fae . -r export --format datafed > dataset_metadata.json

The export maps FAE's flexible metadata to DataFed's schema structure.

Importing from DataFed
----------------------

Import metadata from DataFed records into FAE:

.. code-block:: console

   # Import from DataFed JSON
   datafed get d/12345678 --metadata-only > datafed_meta.json
   fae import --format datafed datafed_meta.json myfile.h5

Bi-directional Sync
-------------------

For ongoing synchronization between local and federated metadata:

.. code-block:: console

   # Push local changes to DataFed
   fae sync push --target datafed:collection/mycollection
   
   # Pull updates from DataFed
   fae sync pull --source datafed:collection/mycollection

Schema Compatibility
--------------------

DataFed supports JSON Schema validation. FAE can validate local metadata against
DataFed schemas before export:

.. code-block:: console

   # Download schema from DataFed
   datafed schema get s/myschema > schema.json
   
   # Validate local metadata
   fae validate --schema schema.json simulation_001.h5

Configuration
-------------

Configure DataFed integration in ``~/.fae-global/integrations.yaml``:

.. code-block:: yaml

   datafed:
     # DataFed endpoint
     endpoint: https://datafed.ornl.gov
     
     # Default collection for exports
     default_collection: c/my_project
     
     # Schema mapping
     schema_map:
       experiment: s/experiment_schema_v2
       simulation: s/simulation_schema_v1
     
     # Auto-sync settings
     auto_sync:
       enabled: false
       interval_minutes: 30

Use Cases
---------

Failed Experiment Recovery
^^^^^^^^^^^^^^^^^^^^^^^^^^

FAE captures metadata for all experiments, including failed ones. This metadata
can later be exported to DataFed for analysis of failure patterns:

.. code-block:: console

   # Find all failed experiments
   fae . -r find '.status == "failed"'
   
   # Export for DataFed analysis
   fae . -r find '.status == "failed"' --export datafed > failed_experiments.json

Collaborative Analysis
^^^^^^^^^^^^^^^^^^^^^^

Export curated datasets with full metadata for team collaboration:

.. code-block:: console

   # Mark files for publication
   fae . -r find '.validated == true' | xargs -I {} fae {} set 'share=true'
   
   # Export sharing set
   fae . -r find '.share == true' --export datafed > shared_dataset.json
   
   # Upload to DataFed
   datafed put --batch shared_dataset.json --collection c/team_project
