# Nugen API

Nugen Intelligence: Powering Specialised Intelligence At Scale.

- Base URL: `https://api.nugen.in`
- Authentication: `Authorization: Bearer <key>`. Read the key from the `NUGEN_API_KEY` environment variable and never hard-code it.
- Get an API key: https://nugen.in/signup
- Documentation: https://docs.nugen.in

## Install

- Python: `pip install git+https://github.com/nugen-in/sdk-python@v2026.11.2`
- TypeScript: `npm install github:nugen-in/sdk-typescript#v2026.11.2`
- MCP server `mcp-exec`: `https://mcp.nugen.in/mcp`
- MCP server `mcp-docs`: `https://docs.nugen.in/mcp`

## Workflow

1. Upload domain knowledge.
2. Define success and failure. Generate a benchmark from the corpus, or upload one curated by domain experts.
3. Create an alignment project and receive an aligned model id.
4. Deploy the model and pass its id as `model` in each inference call.
5. Evaluate, compare and promote. Turn on inference capture, and auto-align keeps the model improving.

Full overview: `skills/nugen/references/overview.md`.

## Resources

- `Alignment Projects`: Create, monitor, stop and delete alignment projects that fine-tune a base model on your documents (7 operations)
- `BYOC`: Bring Your Own Cloud model deployment (2 operations)
- `Benchmarks`: Upload or create benchmarks and read their questions and status (7 operations)
- `Evaluations`: Evaluate a model on a benchmark and read the results (6 operations)
- `Inference`: Chat completions, responses, embeddings and reranking (7 operations)
- `Knowledge`: Upload knowledge sources and track their processing (5 operations)
- `Models`: List base and aligned models, deploy or undeploy aligned models, import base models and export to Hugging Face (8 operations)

Full operation list: `skills/nugen/references/endpoints.md`.

## Rules for agents

- Prefer the SDKs or the MCP servers over hand-written HTTP calls.
- Use the operation identifiers (for example `alignment_projects_create`) when choosing SDK methods or MCP tools.
- Check `deprecated` markers in the endpoint list before using an operation.
- Check https://docs.nugen.in or the docs MCP before guessing an endpoint.

Version `2026.11.2`.
