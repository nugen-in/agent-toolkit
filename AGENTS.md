# Nugen API

Nugen Intelligence: Powering Specialised Intelligence At Scale.

- Base URL: `https://api.nugen.in`
- Authentication: `Authorization: Bearer <key>`. Read the key from the `NUGEN_API_KEY` environment variable and never hard-code it.
- Documentation: https://docs.nugen.in
- OpenAPI spec: `https://api.nugen.in/openapi-public.json` (API build `c9fa69db1d8448e4b1b9c862d4336485d3905876`)

## Ways to integrate

Prefer a typed client or the MCP server over hand-written HTTP calls.

- Python: `pip install nugen`
- TypeScript: `npm install @nugen/sdk`
- MCP server `nugen`: `https://mcp.nugen.in/mcp`
- MCP server `nugen-docs`: `https://docs.nugen.in/mcp`

## Resources

- `Alignment Projects`: Create, monitor, stop and delete alignment projects that fine-tune a base model on your documents (7 operations)
- `BYOC`: Bring Your Own Cloud model deployment (2 operations)
- `Benchmarks`: Upload or create benchmarks and read their questions and status (7 operations)
- `Documents`: Upload documents and track their processing (5 operations)
- `Evaluations`: Evaluate a model on a benchmark and read the results (6 operations)
- `Inference`: Chat completions, responses, embeddings and reranking (7 operations)
- `Models`: List base and aligned models, deploy or undeploy aligned models, import base models and export to Hugging Face (8 operations)

Full operation list: `skills/nugen/references/endpoints.md`.

## Rules for agents

- Use the operation identifiers (for example `alignment_projects_create`) when choosing SDK methods or MCP tools.
- Check `deprecated` markers in the endpoint list before using an operation.
- Treat the OpenAPI spec as the source of truth when this file and the spec disagree.

---

Version `2026.11.0`, API build `c9fa69db1d8448e4b1b9c862d4336485d3905876`.
