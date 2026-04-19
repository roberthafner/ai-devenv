#!/bin/bash

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
PROJECT_DIR=$(dirname "$SCRIPT_DIR")

brew services stop ollama
killall ollama
brew install ollama

launchctl setenv OLLAMA_HOST "0.0.0.0:11434"
launchctl setenv OLLAMA_FLASH_ATTENTION "1"
launchctl setenv OLLAMA_KV_CACHE_TYPE "q8_0"
launchctl setenv OLLAMA_KEEP_ALIVE "-1"
launchctl setenv OLLAMA_NUM_CTX "${OLLAMA_NUM_CTX}"
#launchctl setenv OLLAMA_NUM_PARALLEL "1"
#launchctl setenv OLLAMA_DEBUG "1"

brew services start ollama
brew unlink ollama && brew link ollama
