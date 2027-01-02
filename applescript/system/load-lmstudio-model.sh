#!/usr/bin/env bash

LMS="$HOME/.lmstudio/bin/lms"
MODEL="qwen2.5-coder-7b-instruct-mlx"

# Start the LM Studio server if it isn't running yet
"$LMS" server start

# Load the model into memory (adjust --context-length or --gpu as needed)
"$LMS" load "$MODEL" --yes
