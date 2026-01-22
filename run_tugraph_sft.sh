#!/bin/bash
export CUDA_VISIBLE_DEVICES=0
dataset="tugraph_db_example_train"
model_name_or_path="./models/CodeLlama-7b-instruct-hf"
output_dir="dbgpt_hub_gql/output/adapter/tugraph-lora"
train_log="dbgpt_hub_gql/output/logs/train_tugraph_sft_$(date +%Y%m%d_%H%M).log"
echo "TuGraph SFT Start: $(date)" > ${train_log}
python dbgpt_hub_gql/train/sft_train.py \
    --model_name_or_path ${model_name_or_path} \
    --do_train \
    --dataset ${dataset} \
    --max_source_length 1024 \
    --max_target_length 512 \
    --finetuning_type lora \
    --lora_target q_proj,v_proj \
    --template llama2 \
    --lora_rank 64 \
    --lora_alpha 32 \
    --output_dir ${output_dir} \
    --overwrite_cache \
    --overwrite_output_dir \
    --per_device_train_batch_size 1 \
    --gradient_accumulation_steps 16 \
    --lr_scheduler_type cosine_with_restarts \
    --logging_steps 50 \
    --save_steps 500 \
    --learning_rate 2e-4 \
    --num_train_epochs 5 \
    --plot_loss \
    --fp16 >> ${train_log} 2>&1
echo "TuGraph SFT End: $(date)" >> ${train_log}
