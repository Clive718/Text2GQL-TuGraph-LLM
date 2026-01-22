#!/bin/bash
export CUDA_VISIBLE_DEVICES=0

accelerate launch \
  src/dbgpt_hub_gql/predict_sft.py \
  --model_name_or_path ./models/CodeLlama-7b-instruct-hf \
  --data_path ./data/tugraph_db_example \
  --dataset tugraph_db_example \
  --split dev \
  --output_dir ./output/predict_baseline \
  --bf16 True \
  --per_device_eval_batch_size 1 \
  --gradient_accumulation_steps 1 \
  --max_length 512 \
  --num_beams 1 \
  --do_sample True \
  --temperature 0.7
