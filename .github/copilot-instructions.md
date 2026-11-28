# Nugen API

Nugen Intelligence: Powering Specialised Intelligence At Scale.

Align a base model to your knowledge and use the resulting expert model for generation, embeddings and reranking. An expert model is what the API calls an aligned model (`domain_aligned_models`, `/api/v3/models/aligned`).

Customers can align their choice of open-weight base models and import any model from Hugging Face or cloud storage. A public Hugging Face model imported by any user becomes available to every Nugen user; gated and private models stay scoped to the importing organisation.

- Base URL: `https://api.nugen.in`
- Authentication: `Authorization: Bearer <key>`. Read the key from the `NUGEN_API_KEY` environment variable and never hard-code it.
- Get an API key: https://nugen.in/signup
- Documentation: https://docs.nugen.in

## Install

- Python: `pip install git+https://github.com/nugen-in/sdk-python@v2026.11.3`
- TypeScript: `npm install github:nugen-in/sdk-typescript#v2026.11.3`
- MCP server `mcp-exec`: `https://mcp.nugen.in/mcp`
- MCP server `mcp-docs`: `https://docs.nugen.in/mcp`

## Workflow

1. Upload domain knowledge.
2. Define success and failure. Generate a benchmark from the corpus, or upload one curated by domain experts.
3. Create an alignment project and receive an aligned model id.
4. Deploy the model and pass its id as `model` in each inference call.
5. Evaluate, compare and promote. Turn on inference capture, and auto-align keeps the model improving.

Full overview: `skills/nugen/references/overview.md`.

## Combining experts

1. One model for all: embed, rerank and generate with the same expert model id, so retrieval and generation share one understanding of the domain.
2. Confidence, span by span: accept, retry or hand to a human based on the score.
3. Router: send each request to the right expert, and route low-confidence answers to another expert or a frontier model.

## Where to look

1. This file for the rules and the install commands.
2. `skills/nugen/SKILL.md` for the workflow and conventions.
3. https://docs.nugen.in or the docs MCP for reference.
4. The MCP servers above to act on the API.

## Resources

- `Alignment Projects`: Create, monitor, stop and delete alignment projects that fine-tune a base model on your documents (7 operations)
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
- Inference capture is off by default. Ask the user before turning it on.

Version `2026.11.3`.
