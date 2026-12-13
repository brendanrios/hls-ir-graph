# hls-ir-graph

Backend-aware preprocessing for written C/C++ HLS projects. It emits textual
LLVM, explicit directive/provenance sidecars, and enriched ProGraML JSON without
depending on a particular dataset, archive layout, label source, or ML model.

```bash
pip install -e .
hls-project-to-graph PROJECT_DIR OUTPUT_DIR --backend bambu
```

The initial adapters are:

- **Vitis**: Vitis Clang synthesis IR and compiler-reported pragma enrichment.
- **Bambu**: unoptimized Clang-16 LLVM with a debug-derived semantic type table.
  Full template names are restored before graphing, with strict AC coverage.
  See [debug type recovery](docs/DEBUG_TYPE_RECOVERY.md). Provenance
  explicitly records that Bambu's custom PandA plugins are not represented.

## Package structure

```text
src/hls_ir_graph/
  frontends/   backend compilation adapters and LLVM cleanup policy
  graph/       ProGraML conversion, hierarchy, directives, relations
  config.py    dataset-independent tool configuration
  pipeline.py  public staged and end-to-end APIs
  cli.py       project-oriented CLI
```

Frontend adapters and graph transforms are separate so a backend can add
post-frontend LLVM processing without coupling it to graph serialization.
Dataset ingestion belongs in `wa-hls4ml-ingest`; training and augmentation
belong in `hls-surrogate-lab`.

The [artifact contract](docs/ARTIFACT_CONTRACT.md) and [pragma schema](docs/PRAGMA_SCHEMA.md) describe the outputs. For backend and transform extensions, see [extension points](docs/EXTENDING.md).

For an hls4ml Bambu smoke project, run `scripts/reproduce_bambu_preprocessing.sh`. To regenerate a project from a retained model bundle, set `HLS4ML_ROOT` to a Bambu-enabled hls4ml checkout and run `scripts/reproduce_bambu_hls4ml_project.sh ARCHIVE_PROJECT`. Both scripts accept `BAMBU_PYTHON` and `GRAPH_PYTHON` interpreter overrides.

```bash
PYTHONPATH=src python -m unittest discover -s tests -v
```
