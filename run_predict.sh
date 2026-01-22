#!/bin/bash
export CUDA_VISIBLE_DEVICES=0

python dbgpt_hub_gql/predict/predict.py \
  --model_name_or_path ./models/CodeLlama-7b-instruct-hf \
  --template llama2 \
  --finetuning_type none \
  --predicted_input_filename dbgpt_hub_gql/data/tugraph-db-example/dev_utf8.json \
  --predicted_out_filename dbgpt_hub_gql/output/pred/tugraph_db_example_dev.txt
