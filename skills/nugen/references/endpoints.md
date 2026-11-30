# Nugen API endpoints

40 operations.

## Alignment Projects

Create, monitor, stop and delete alignment projects that align a base model to your knowledge and produce an expert model. Run one per domain or base model. Next: deploy the expert model.

### `alignment_projects_create`

`POST /api/v3/alignment-projects/create`: Create Alignment

Create a new domain alignment workflow.

Request body: `AlignmentProjectCreateRequest`

Response 200: `AlignmentProjectCreateResponse`

### `alignment_projects_list`

`GET /api/v3/alignment-projects/list`: List Alignment Projects

List the caller's alignment projects as summary rows.

Parameters:
- `status` (query): Filter by alignment project status
- `limit` (query): Number of alignment projects to return
- `offset` (query): Number of alignment projects to skip

Response 200: `AlignmentProjectListResponse`

### `alignment_projects_get`

`GET /api/v3/alignment-projects/{alignment_id}`: Get Alignment Project

Retrieve detailed information about a specific alignment project.

Parameters:
- `alignment_id` (path, required): ID of the alignment project, returned when it was created

Response 200: `AlignmentProjectGetResponse`

### `alignment_projects_delete`

`DELETE /api/v3/alignment-projects/{alignment_id}`: Delete Alignment

Delete an alignment project permanently.

Parameters:
- `alignment_id` (path, required): ID of the alignment project, returned when it was created

Response 200: `AlignmentProjectDeleteResponse`

### `alignment_projects_status`

`GET /api/v3/alignment-projects/{alignment_id}/status`: Get Alignment Status

The polled status of one alignment project.

Parameters:
- `alignment_id` (path, required): ID of the alignment project, returned when it was created

Response 200: `AlignmentProjectStatusResponse`

### `alignment_projects_stop`

`POST /api/v3/alignment-projects/{alignment_id}/stop`: Stop Alignment

Stop an in-progress train-time alignment.

Parameters:
- `alignment_id` (path, required): ID of the alignment project, returned when it was created

Response 200: `AlignmentProjectStopResponse`

### `alignment_projects_auto_align`

`POST /api/v3/alignment-projects/{alignment_id}/auto-align`: Start Auto-Align

Submit a target alignment score and let the system plan the run as a recursive self-improvement loop: each checkpoint is scored, and the score steers the next phase.

Parameters:
- `alignment_id` (path, required): ID of the alignment project, returned when it was created

Request body: `AlignmentProjectAutoAlignRequest`

Response 202: `AlignmentProjectAutoAlignResponse`

## Benchmarks

Generate benchmarks from your knowledge or upload expert curated ones, and read their questions and status. Next: align a base model in an alignment project.

### `benchmarks_create`

`POST /api/v3/benchmarks/create`: Create Benchmark

Create a new benchmark generation run from knowledge.

Request body: `BenchmarkCreateRequest`

Response 200: `BenchmarkCreateResponse`

### `benchmarks_upload`

`POST /api/v3/benchmarks/upload`: Upload Benchmark

Upload a pre-prepared benchmark file of instruction and response samples.

Response 200: `BenchmarkUploadResponse`

### `benchmarks_list`

`GET /api/v3/benchmarks/list`: List Benchmarks

Retrieve all benchmarks for the user.

Parameters:
- `status` (query): Filter by benchmark status
- `limit` (query): Number of benchmarks to return
- `offset` (query): Number of benchmarks to skip

Response 200: `BenchmarkListResponse`

### `benchmarks_get`

`GET /api/v3/benchmarks/{benchmark_id}`: Get Benchmark

Get one benchmark by ID.

Parameters:
- `benchmark_id` (path, required): ID of the benchmark, returned when it was created

Response 200: `BenchmarkGetResponse`

### `benchmarks_delete`

`DELETE /api/v3/benchmarks/{benchmark_id}`: Delete Benchmark

Delete a benchmark permanently.

Parameters:
- `benchmark_id` (path, required): ID of the benchmark, returned when it was created

Response 200: `BenchmarkDeleteResponse`

### `benchmarks_status`

`GET /api/v3/benchmarks/{benchmark_id}/status`: Get Benchmark Status

Get the status of a benchmark generation run.

Parameters:
- `benchmark_id` (path, required): ID of the benchmark, returned when it was created

Response 200: `BenchmarkStatusResponse`

### `benchmarks_data`

`GET /api/v3/benchmarks/{benchmark_id}/data`: Get Generated Benchmark

Retrieve complete benchmark data with all samples.

Parameters:
- `benchmark_id` (path, required): ID of the benchmark, returned when it was created

Response 200: `BenchmarkDataResponse`

## Evaluations

Evaluate and compare expert models on the same benchmark to choose, route and promote them

### `evaluations_create`

`POST /api/v3/evaluations/create`: Create Evaluation

Create a new model evaluation using an existing benchmark.

Request body: `EvaluationCreateRequest`

Response 200: `EvaluationCreateResponse`

### `evaluations_list`

`GET /api/v3/evaluations/list`: List User Evaluations

Retrieve all evaluations for the authenticated user.

Parameters:
- `status` (query): Filter by evaluation status
- `model_id` (query): Filter by model ID
- `limit` (query): Number of evaluations to return
- `offset` (query): Number of evaluations to skip

Response 200: `EvaluationListResponse`

### `evaluations_get`

`GET /api/v3/evaluations/{evaluation_id}`: Get Evaluation

Get one evaluation by ID.

Parameters:
- `evaluation_id` (path, required): ID of the evaluation, returned when it was created

Response 200: `EvaluationGetResponse`

### `evaluations_delete`

`DELETE /api/v3/evaluations/{evaluation_id}`: Delete Evaluation

Delete an evaluation permanently. This endpoint permanently removes an evaluation and all its associated data.

Parameters:
- `evaluation_id` (path, required): ID of the evaluation, returned when it was created

Response 200: `EvaluationDeleteResponse`

### `evaluations_status`

`GET /api/v3/evaluations/{evaluation_id}/status`: Get Evaluation Status

Get the current status of an evaluation.

Parameters:
- `evaluation_id` (path, required): ID of the evaluation, returned when it was created

Response 200: `EvaluationStatusResponse`

### `evaluations_results`

`GET /api/v3/evaluations/{evaluation_id}/results`: Get Evaluation Results

Retrieve the complete results of a finished evaluation.

Parameters:
- `evaluation_id` (path, required): ID of the evaluation, returned when it was created

Response 200: `EvaluationResultsResponse`

## Inference

Generate, embed and rerank with one expert model id, with span-by-span confidence scores and OpenAI and Anthropic compatible APIs. Next: evaluate and compare your experts.

### `inference_capture_get`

`GET /api/v3/inference/capture`: Inference Settings

Read the capture settings for your organisation. Whether Nugen keeps the instructions you send and the responses your models return.

Response 200: `InferenceCaptureGetResponse`

### `inference_capture_update`

`PATCH /api/v3/inference/capture`: Update Inference Settings

Turn capture on or off for your organisation.

Request body: `InferenceCaptureRequest`

Response 200: `InferenceCaptureGetResponse`

### `inference_embeddings`

`POST /api/v3/inference/embeddings`: Generate Embeddings

Generate dense vector embeddings for input text.

Request body: `EmbeddingRequest`

Response 200: `EmbeddingResponse`

### `inference_chat_completions`

`POST /api/v3/inference/chat/completions`: Generate Chat Completions

Generate conversational responses with streaming support and multimodal capabilities.

Request body: `ChatCompletionRequest`

Response 200: `ChatCompletionResponse`

### `inference_responses`

`POST /api/v3/inference/responses`: Generate Responses

OpenAI `responses.create` compatible endpoint.

Request body: `ResponsesCreateRequest`

Response 200: `ResponsesCreateResponse`

### `inference_rerank`

`POST /api/v3/inference/reranker`: Rerank Documents

Rerank documents based on semantic relevance to a query.

Request body: `RerankRequest`

Response 200: `RerankResponse`

### `inference_messages`

`POST /api/v3/inference/messages/v2`: Generate Messages

Accepts the Anthropic Messages request shape and answers in the Anthropic Messages response shape. Set `model` to an aligned model id.

Request body: `AnthropicRequest`

Response 200: `AnthropicResponse`

## Knowledge

Connect or upload the knowledge your expert models learn from, and track its processing. Next: define success with a benchmark.

### `knowledge_upload`

`POST /api/v3/knowledge/upload`: Add Knowledge

Connect or upload knowledge. This endpoint takes uploaded files; the enterprise edition also connects cloud storage.

Response 200: `KnowledgeUploadResponse`

### `knowledge_list`

`GET /api/v3/knowledge/list`: List Knowledge

Retrieve all knowledge and categories for the authenticated user.

Parameters:
- `status` (query): Filter by knowledge status
- `limit` (query): Number of knowledge items to return
- `offset` (query): Number of knowledge items to skip

Response 200: `KnowledgeListResponse`

### `knowledge_status`

`GET /api/v3/knowledge/{document_id}/status`: Get Knowledge Status

Check the upload and processing status of a knowledge document.

Parameters:
- `document_id` (path, required): ID of the knowledge item, returned when it was added

Response 200: `KnowledgeStatusResponse`

### `knowledge_get`

`GET /api/v3/knowledge/{document_id}`: Get Knowledge

Fetch a knowledge item's details.

Parameters:
- `document_id` (path, required): ID of the knowledge item, returned when it was added

Response 200: `KnowledgeGetResponse`

### `knowledge_delete`

`DELETE /api/v3/knowledge/{document_id}`: Delete Knowledge

Permanently delete a knowledge item.

Parameters:
- `document_id` (path, required): ID of the knowledge item, returned when it was added

Response 200: `KnowledgeDeleteResponse`

## Models

List base models and your aligned expert models, deploy or undeploy them, import any base model from Hugging Face and export to Hugging Face. Next: call the expert model through inference.

### `models_list_base`

`GET /api/v3/models/base`: List Base Models

Retrieve the list of available base models.

Parameters:
- `alignment_ready` (query): Only models that can, or cannot, be aligned
- `inference_ready` (query): Only models that are, or are not, deployed for inference
- `type` (query): Only models whose type matches exactly, e.g. text-generation or embedding
- `limit` (query): Number of models to return
- `offset` (query): Number of models to skip

Response 200: `ModelListBaseResponse`

### `models_list_aligned`

`GET /api/v3/models/aligned`: List Aligned Models

Retrieve all domain-aligned models for the authenticated user.

Parameters:
- `deployment_status` (query): Only models in this deployment state
- `base_model_id` (query): Only models aligned from this base model, by exact id
- `limit` (query): Number of models to return
- `offset` (query): Number of models to skip

Response 200: `ModelListAlignedResponse`

### `models_get`

`GET /api/v3/models/{model_id}`: Get Model

Get one aligned model by ID.

Parameters:
- `model_id` (path, required): ID of the model, as listed by GET /models/aligned or GET /models/base

Response 200: `ModelGetResponse`

### `models_deploy`

`POST /api/v3/models/{model_id}/deployment`: Deploy Aligned Model

Deploy an aligned model for inference use, or hot-swap its latest checkpoint if already deployed.

Parameters:
- `model_id` (path, required): ID of the model, as listed by GET /models/aligned or GET /models/base
- `early` (query): Deploy the newest checkpoint of a run still in train-time alignment. The inference GPU serves the latest checkpoint it has written and refreshes on its own, so answers change as train-time alignment continues. Evaluation is unaffected and still runs on the finished model.

Response 200: `ModelDeployResponse`

### `models_undeploy`

`DELETE /api/v3/models/{model_id}/deployment`: Undeploy Model

Undeploy a deployed aligned model.

Parameters:
- `model_id` (path, required): ID of the model, as listed by GET /models/aligned or GET /models/base

Response 200: `ModelUndeployResponse`

### `models_deployment_status`

`GET /api/v3/models/{model_id}/deployment/status`: Get Deployment Status

Check the deployment status of an aligned model.

Parameters:
- `model_id` (path, required): ID of the model, as listed by GET /models/aligned or GET /models/base

Response 200: `ModelDeploymentStatusResponse`

### `models_export_hf`

`POST /api/v3/models/{model_id}/export-hf`: Export to Hugging Face

Export the aligned model's weights to the given Hugging Face repository.

Parameters:
- `model_id` (path, required): ID of the model, as listed by GET /models/aligned or GET /models/base

Request body: `ModelExportHfRequest`

Response 200: `ModelExportHfResponse`

### `models_import_base`

`POST /api/v3/models/base/import`: Import from Hugging Face

Import a base model from Hugging Face or a cloud storage bucket.

Request body: `ModelImportBaseRequest`

Response 200: `ModelImportBaseResponse`
