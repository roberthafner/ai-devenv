# ai-devenv

`ai-devenv` provides a containerized development environment integrated with an AI command-line interface. This project is designed to offer a secure, isolated, and reproducible environment where AI agents can assist in software development tasks by interacting with your codebase through a controlled containerized interface.

Currently, the project supports **Claude Code** in `yolo` mode, with a modular architecture that allows for the integration of other AI command-line interfaces in the future.

## Overview

The architecture is specifically optimized for macOS systems with unified memory (Apple Silicon). 

- **Host Layer**: Runs `ollama` on the host machine to leverage the hardware's GPU and unified memory. The `gemma4` model is used to provide the underlying intelligence.
- **Container Layer**: An `ai-devenv` Docker container runs the AI CLI (e.g., Claude Code).
- **Security & Isolation**: The container mounts a single, specific directory from your host system. This restricts the AI's read and write permissions strictly to the designated project directory, ensuring that the agent cannot access or modify other parts of your host filesystem.

## Prerequisites

Before you begin, ensure you have the following installed:

- **Container Runtime**: [Docker Desktop](https://www.docker.com/products/docker-desktop/) or [Rancher Desktop](https://rancherdesktop.io/).
- **Claude Code (Optional)**: You may optionally install Claude Code on your host machine for testing purposes.

## Setup Guide

Follow these steps to configure your environment.

### Step 1: Adjust GPU Memory Allocation

To ensure optimal performance for the LLM on macOS, you should adjust the memory allocated to the GPU.

Run the following script and set the memory limit to approximately **75%** of your available unified memory:

```bash
./mac/adjust_memory_limit.sh
```

### Step 2: Configure Environment Variables

Create a `.env` file in the project root. You may need to tune the following variables based on your specific hardware capabilities:

```env
# Ollama Configuration
OLLAMA_MODEL
OLLAMA_NUM_CTX

# Anthropic Configuration
ANTHROPIC_DEFAULT_HAIKU_MODEL
ANTHROPIC_DEFAULT_SONNET_MODEL
ANTHROPIC_DEFAULT_OPUS_MODEL
ANTHROPIC_BASE_URL

# Claude Code Configuration
CLAUDE_CODE_MAX_TOKENS
```

### Step 3: Setup Ollama

Use the provided setup script to install `ollama` via `brew` and configure the necessary environment variables for `launchctl`.

```bash
./ollama/setup_ollama.sh
```

### Step 4: Run the AI Model

Start the Ollama model using the following script. By default, this script will keep the model running indefinitely.

```bash
./ollama/run_model.sh
```

To stop the model, run:

```bash
./ollama/stop_models.sh
```

### Step 5: (Optional) Verify Host Configuration

If you have Claude Code installed on your host machine, you can run a test to confirm that the Claude Code can successfully communicate with the running Ollama instance.

```bash
./claude/run_claude.sh
```

### Step 6: Build the Container

Build the `ai-devenv` Docker container:

```bash
./docker/build_container.sh
```

### Step 7: Launch the Development Container

Start the container and enter its interactive shell:

```bash
./docker/run_container.sh
```

### Step 8: Start Claude Code in the Container

Once inside the container, initialize Claude Code in `yolo` mode. Please note that the initial startup may take several seconds:

```bash
claude --yolo
```
