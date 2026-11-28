---
name: nugen
description: Use when writing or debugging code that calls the Nugen API (Alignment Projects, Benchmarks, Evaluations, Inference, Knowledge, Models), working with knowledge and expert models, choosing endpoints, authenticating, or using the Nugen SDK packages or MCP server.
---

# Nugen API

Nugen Intelligence: Powering Specialised Intelligence At Scale.

## Basics

- Base URL: `https://api.nugen.in`
- Auth: `Authorization: Bearer <key>`, key from `NUGEN_API_KEY`. Never hard-code keys.
- Get an API key: https://nugen.in/signup
- Customers can align their choice of open-weight base models and import any model from Hugging Face or cloud storage. A public Hugging Face model imported by any user becomes available to every Nugen user; gated and private models stay scoped to the importing organisation.
- Inference capture is off by default. Ask the user before turning it on.
- Python SDK: `pip install git+https://github.com/nugen-in/sdk-python@v2026.11.3`
- TypeScript SDK: `npm install github:nugen-in/sdk-typescript#v2026.11.3`
- MCP server `mcp-exec`: `https://mcp.nugen.in/mcp`
- MCP server `mcp-docs`: `https://docs.nugen.in/mcp`
- Docs: https://docs.nugen.in

## Resources

- **Alignment Projects**: Create, monitor, stop and delete alignment projects that fine-tune a base model on your documents (alignment_projects_create, alignment_projects_list, alignment_projects_get, alignment_projects_delete, alignment_projects_status, alignment_projects_stop, alignment_projects_auto_align)
- **Benchmarks**: Upload or create benchmarks and read their questions and status (benchmarks_create, benchmarks_upload, benchmarks_list, benchmarks_get, benchmarks_delete, benchmarks_status, benchmarks_data)
- **Evaluations**: Evaluate a model on a benchmark and read the results (evaluations_create, evaluations_list, evaluations_get, evaluations_delete, evaluations_status, evaluations_results)
- **Inference**: Chat completions, responses, embeddings and reranking (inference_embeddings, inference_chat_completions, inference_responses, inference_rerank, inference_capture_get, inference_capture_update, inference_messages)
- **Knowledge**: Upload knowledge sources and track their processing (knowledge_create, knowledge_list, knowledge_status, knowledge_get, knowledge_delete)
- **Models**: List base and aligned models, deploy or undeploy aligned models, import base models and export to Hugging Face (models_list_base, models_list_aligned, models_get, models_deploy, models_undeploy, models_deployment_status, models_export_hf, models_import_base)

## Workflow

1. Upload domain knowledge.
2. Define success and failure. Generate a benchmark from the corpus, or upload one curated by domain experts.
3. Create an alignment project and receive an aligned model id.
4. Deploy the model and pass its id as `model` in each inference call.
5. Evaluate, compare and promote. Turn on inference capture, and auto-align keeps the model improving.

## References

- `references/overview.md`: what the platform does, compatible inference URLs, id and list conventions.
- `references/endpoints.md`: every operation with method, path, parameters and response type.

Load a reference file only when the task needs it.
