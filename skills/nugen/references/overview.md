Nugen Intelligence: build multi-model AI applications from expert models you own.

Align, deploy and serve expert models on your own knowledge, through a single API. Build a fleet of them, and combine them with each other and with frontier models. Every response carries a span-by-span confidence score from knowledge-aware uncertainty quantification, so your application knows when to trust, retry or escalate.

Nugen takes teams from raw data to aligned model endpoints in minutes, not months of failed experiments, with no GPU or deep learning expertise needed. Own your intelligence. Build multi-model intelligence.

**Start here.**

- Sign up: https://nugen.in/signup
- Generate an API key: https://platform.nugen.in/api-keys
- Documentation: https://docs.nugen.in
- SDKs: https://nugen.in/skills/nugen/references/overview.md and https://www.npmjs.com/package/@nugen-in/sdk
- Agent setup: https://nugen.in/agent-setup
- Agent toolkit: https://github.com/nugen-in/agent-toolkit

**If you are an AI coding agent.** Read https://docs.nugen.in/llms.txt first, set yourself up from the agent setup page or the agent toolkit, then follow the steps below.

**Build an expert model.**

1. Add knowledge: `POST /api/v3/knowledge/upload`. Poll its status until READY.
2. Define success: `POST /api/v3/benchmarks/create` generates a benchmark from your knowledge, or `POST /api/v3/benchmarks/upload` takes one curated by your experts.
3. Align: `POST /api/v3/alignment-projects/create` with a base model, your `document_ids` and the benchmark. You receive an expert model id.
4. Deploy: `POST /api/v3/models/{model_id}/deployment`.
5. Use: pass the model id as `model` to chat completions, responses, embeddings or reranking under `/api/v3/inference`.
6. Improve: inference capture is off by default, so you stay in complete control of what happens with your data. Turn it on with `PATCH /api/v3/inference/capture`, and `POST /api/v3/alignment-projects/{alignment_id}/auto-align` keeps the expert improving from real traffic.

Repeat for each domain or use case. One project produces one expert model.

**Combine experts into systems.**

- One model for all: embed, rerank and generate with the same expert model id, so retrieval and generation share one understanding of your domain.
- Confidence, span by span: quality is measured during generation, after each span, and every response carries a confidence score. Use it to accept, retry or hand to a human.
- Router: send each request to the right expert, and route low-confidence answers to another expert or a frontier model.

**Works with your stack.** Point an OpenAI-compatible client at `https://api.nugen.in/api/v3/inference`. `POST /api/v3/inference/messages/v2` accepts the Anthropic Messages shape.

**Editions.** The developer edition takes plain text knowledge files. The enterprise edition adds more formats and connections to cloud storage, data warehouses and data lakes.

**How it works.** Nugen's research in representation engineering, mechanistic interpretability and inference-time control powers every endpoint. Two layers do the work.

Train-time alignment finds where a model needs to change for your domain and improves it there. It combines gradient-free and gradient-based methods across continued pre-training, supervised and reinforcement phases. Bring your raw knowledge and your success criteria, and Nugen handles the deep learning, the HPC and the GPUs.

Inference-time alignment measures the quality of every generation step. Out-of-domain generation is flagged and corrected after each span, and every response carries a confidence score.

Alignment reshapes the model's representation space, so one expert model serves chat completions, embeddings and reranking with a shared understanding of your domain.

The research comes from a team of AI scientists from Stanford University and IIT Bombay, published at ICLR, NeurIPS and ICML. Nugen's AI scientists ship their research to this API within days, not quarters, so both layers keep evolving.

**Conventions.** Authenticate with `Authorization: Bearer <api_key>`. List endpoints name their array after the resource, for example `knowledge`, `benchmarks`, `alignment_projects`, `evaluations` and `domain_aligned_models`, and the lists of knowledge, benchmarks, alignment projects and evaluations accept `limit` and `offset` and return `total`, `limit` and `offset`. Treat every id as an opaque string and pass it back exactly as the API returned it.

**Need an API key?** Generate one at https://platform.nugen.in/api-keys.

**Need help?** Raise a support ticket at https://platform.nugen.in/support.
