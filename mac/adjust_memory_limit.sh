#!/bin/bash

# Default Behavior:
# By default, macOS Silicon limits any single process to roughly 75% of total
# system RAM to keep the OS stable.
#
# Context Window:
# If your model isn't using enough memory, you might actually need to increase
# the context window (num_ctx) rather than a VRAM limit.
#
# If you are trying to force a huge model to fit, Ollama will automatically
# offload layers to your CPU/RAM if the GPU memory is full.

# Tell macOS to allow the GPU to use more of your memory.
# For my machine with a 128GB of unified memory, I aim to give the GPU around
# 110GB. Leaving ~18GB for macOS and other applicaitons.
#
sudo sysctl iogpu.wired_limit_mb=112640
