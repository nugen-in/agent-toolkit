# Nugen API endpoints

Generated from API build `c9fa69db1d8448e4b1b9c862d4336485d3905876`. 42 operations.

## Alignment Projects

Create, monitor, stop and delete alignment projects that fine-tune a base model on your documents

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

## BYOC

Bring Your Own Cloud model deployment

### `byoc_clusters_create`

`POST /api/v3/byoc/clusters`: Deploy in your own cloud or cluster

Deploy alignment infrastructure inside your own cloud or cluster. Register your cloud environment or existing Kubernetes cluster.

Request body: `ByocClusterCreateRequest`

Response 202: `ByocClusterCreateResponse`

### `byoc_clusters_status`

`GET /api/v3/byoc/clusters/{cluster_id}/status`: Get Cluster Health

Provisioning progress and health for one environment.

Parameters:
- `cluster_id` (path, required): ID of the BYOC cluster, returned when it was registered

Response 200: `ByocClusterStatusResponse`

## Benchmarks

Upload or create benchmarks and read their questions and status

### `benchmarks_create`

`POST /api/v3/benchmarks/create`: Create Benchmark

Create a new benchmark generation run from documents.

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

## Documents

Upload documents and track their processing

### `documents_create`

`POST /api/v3/documents/create`: Upload Documents

Upload multiple documents.

Response 200: `DocumentCreateResponse`

### `documents_list`

`GET /api/v3/documents/list`: List Documents

Retrieve all documents and categories for the authenticated user.

Parameters:
- `status` (query): Filter by document status
- `limit` (query): Number of documents to return
- `offset` (query): Number of documents to skip

Response 200: `DocumentListResponse`

### `documents_status`

`GET /api/v3/documents/{document_id}/status`: Get Document Status

Check the upload status of a document.

Parameters:
- `document_id` (path, required): ID of the document, returned when it was uploaded

Response 200: `DocumentStatusResponse`

### `documents_get`

`GET /api/v3/documents/{document_id}`: Get Document

Fetch a document's details.

Parameters:
- `document_id` (path, required): ID of the document, returned when it was uploaded

Response 200: `DocumentGetResponse`

### `documents_delete`

`DELETE /api/v3/documents/{document_id}`: Delete Document

Permanently delete a document.

Parameters:
- `document_id` (path, required): ID of the document, returned when it was uploaded

Response 200: `DocumentDeleteResponse`

## Evaluations

Evaluate a model on a benchmark and read the results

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

Chat completions, responses, embeddings and reranking

### `inference_embeddings`

`POST /api/v3/inference/embeddings`: Generate Embeddings

Generate dense vector embeddings for input text.

Request body: `EmbeddingRequest`

Response 200: `EmbeddingResponse`

### `inference_chat_completions`

`POST /api/v3/inference/chat/completions`: Generate Chat Completions

Generate conversational responses with streaming support and multimodal capabilities.

Parameters:
- `X-Session-ID` (header): Session identifier for multi-turn conversation tracking

Request body: `ChatCompletionRequest`

Response 200: `ChatCompletionResponse`

### `inference_responses`

`POST /api/v3/inference/responses`: Generate Responses

OpenAI `responses.create` compatible endpoint.

Parameters:
- `X-Session-ID` (header)

Request body: `ResponsesCreateRequest`

Response 200: `ResponsesCreateResponse`

### `inference_rerank`

`POST /api/v3/inference/reranker`: Rerank Documents

Rerank documents based on semantic relevance to a query.

Request body: `RerankRequest`

Response 200: `RerankResponse`

### `inference_capture_get`

`GET /api/v3/inference/capture`: Inference Settings

Read the capture settings for your organisation. Whether Nugen keeps the instructions you send and the responses your models return.

Response 200: `InferenceCaptureGetResponse`

### `inference_capture_update`

`PATCH /api/v3/inference/capture`: Update Inference Capture Settings

Turn capture on or off for your organisation.

Request body: `InferenceCaptureRequest`

Response 200: `InferenceCaptureGetResponse`

### `inference_messages`

`POST /api/v3/inference/messages/v2`: Anthropic-compatible Messages

Accepts the Anthropic Messages request shape and answers in the Anthropic Messages response shape. Set `model` to an aligned model id.

Parameters:
- `X-Session-ID` (header)

Request body: `AnthropicRequest`

Response 200: `AnthropicResponse`

## Models

List base and aligned models, deploy or undeploy aligned models, import base models and export to Hugging Face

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
