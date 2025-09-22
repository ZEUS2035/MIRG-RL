CFG=""
LOG_FILE=""

swift rlhf \
    --rlhf_type grpo \
    --model  ""  \
    --model_type qwen2_vl \
    --external_plugins examples/train/grpo/plugin/plugin.py \
    --reward_funcs external_gr1v_acc format external_box_format \
    --vllm_device auto \
    --train_type full \
    --torch_dtype bfloat16 \
    --attn_impl flash_attn \
    --dataset "" \
    --max_length 4096 \
    --max_completion_length 4096 \
    --num_train_epochs 1 \
    --per_device_train_batch_size 4 \
    --per_device_eval_batch_size 4 \
    --learning_rate 1e-6 \
    --gradient_accumulation_steps 4 \
    --eval_steps 500 \
    --save_steps 100 \
    --save_total_limit 2 \
    --logging_steps 1 \
    --output_dir output/GRPO_Grounding/${CFG} \
    --warmup_ratio 0.05 \
    --dataloader_num_workers 4 \
    --num_generations 8 \
    --use_vllm true \
    --vllm_gpu_memory_utilization 0.5 \
    --system 'examples/train/grpo/prompt.txt' \
    --deepspeed zero3 \
    --log_completions true \
    --temperature 1.0 \
    --vllm_limit_mm_per_prompt '{"image": 6}' \
    --top_p 0.85 \
    --sleep_level 1 \
    --report_to tensorboard 2>&1 | tee ${LOG_FILE}
