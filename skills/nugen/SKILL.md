---
name: nugen
description: Use when writing or debugging code that calls the Nugen API (Alignment Projects, BYOC, Benchmarks, Documents, Evaluations, Inference, Models), choosing endpoints, authenticating, or using the Nugen SDK packages or MCP server.
---

# Nugen API

Nugen Intelligence: Powering Specialised Intelligence At Scale.

## Basics

- Base URL: `https://api.nugen.in`
- Auth: `Authorization: Bearer <key>`, key from `NUGEN_API_KEY`. Never hard-code keys.
- Python SDK: `pip install nugen`
- TypeScript SDK: `npm install @nugen/sdk`
- MCP server `nugen`: `https://mcp.nugen.in/mcp`
- MCP server `nugen-docs`: `https://docs.nugen.in/mcp`
- Docs: https://docs.nugen.in

## Resources

- **Alignment Projects**: Create, monitor, stop and delete alignment projects that fine-tune a base model on your documents (alignment_projects_create, alignment_projects_list, alignment_projects_get, alignment_projects_delete, alignment_projects_status, alignment_projects_stop, alignment_projects_auto_align)
- **BYOC**: Bring Your Own Cloud model deployment (byoc_clusters_create, byoc_clusters_status)
- **Benchmarks**: Upload or create benchmarks and read their questions and status (benchmarks_create, benchmarks_upload, benchmarks_list, benchmarks_get, benchmarks_delete, benchmarks_status, benchmarks_data)
- **Documents**: Upload documents and track their processing (documents_create, documents_list, documents_status, documents_get, documents_delete)
- **Evaluations**: Evaluate a model on a benchmark and read the results (evaluations_create, evaluations_list, evaluations_get, evaluations_delete, evaluations_status, evaluations_results)
- **Inference**: Chat completions, responses, embeddings and reranking (inference_embeddings, inference_chat_completions, inference_responses, inference_rerank, inference_capture_get, inference_capture_update, inference_messages)
- **Models**: List base and aligned models, deploy or undeploy aligned models, import base models and export to Hugging Face (models_list_base, models_list_aligned, models_get, models_deploy, models_undeploy, models_deployment_status, models_export_hf, models_import_base)

## References

- `references/endpoints.md`: every operation with method, path, parameters and response type.

Load a reference file only when the task needs it.
