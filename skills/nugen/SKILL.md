---
name: nugen
description: Use when writing or debugging code that calls the Nugen API (Alignment Projects, Benchmarks, Evaluations, Inference, Knowledge, Models), working with knowledge and expert models, choosing endpoints, authenticating, or using the Nugen SDK packages or MCP server.
---

# Nugen API

Nugen Intelligence: build multi-model AI applications from expert models you own.

## Basics

- Base URL: `https://api.nugen.in`
- Auth: `Authorization: Bearer <key>`, key from `NUGEN_API_KEY`. Never hard-code keys.
- Get an API key: https://nugen.in/signup
- Customers can align their choice of open-weight base models and import any model from Hugging Face or cloud storage. A public Hugging Face model imported by any user becomes available to every Nugen user; gated and private models stay scoped to the importing organisation.
- Inference capture is off by default. Ask the user before turning it on.
- Python SDK: `pip install nugen-sdk`
- TypeScript SDK: `npm install @nugen-in/sdk`
- MCP server `mcp-exec`: `https://mcp.nugen.in/mcp`
- MCP server `mcp-docs`: `https://docs.nugen.in/mcp`
- Docs: https://docs.nugen.in

## Resources

- **Alignment Projects**: Create, monitor, stop and delete alignment projects that align a base model to your knowledge and produce an expert model. Run one per domain or base model. Next: deploy the expert model. (alignment_projects_create, alignment_projects_list, alignment_projects_get, alignment_projects_delete, alignment_projects_status, alignment_projects_stop, alignment_projects_auto_align)
- **Benchmarks**: Generate benchmarks from your knowledge or upload expert curated ones, and read their questions and status. Next: align a base model in an alignment project. (benchmarks_create, benchmarks_upload, benchmarks_list, benchmarks_get, benchmarks_delete, benchmarks_status, benchmarks_data)
- **Evaluations**: Evaluate and compare expert models on the same benchmark to choose, route and promote them (evaluations_create, evaluations_list, evaluations_get, evaluations_delete, evaluations_status, evaluations_results)
- **Inference**: Generate, embed and rerank with one expert model id, with span-by-span confidence scores and OpenAI and Anthropic compatible APIs. Next: evaluate and compare your experts. (inference_capture_get, inference_capture_update, inference_embeddings, inference_chat_completions, inference_responses, inference_rerank, inference_messages)
- **Knowledge**: Connect or upload the knowledge your expert models learn from, and track its processing. Next: define success with a benchmark. (knowledge_upload, knowledge_list, knowledge_status, knowledge_get, knowledge_delete)
- **Models**: List base models and your aligned expert models, deploy or undeploy them, import any base model from Hugging Face and export to Hugging Face. Next: call the expert model through inference. (models_list_base, models_list_aligned, models_get, models_deploy, models_undeploy, models_deployment_status, models_export_hf, models_import_base)

## References

- `references/overview.md`: what the platform does, compatible inference URLs, id and list conventions.
- `references/endpoints.md`: every operation with method, path, parameters and response type.

Load a reference file only when the task needs it.
