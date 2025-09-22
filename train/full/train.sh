CFG=""
LOG_FILE=""

CUDA_VISIBLE_DEVICES=0,1,2,3,4,5,6,7 \
swift sft \
    --model "" \
    --model_type qwen2_vl \
    --train_type full \
    --dataset "" \
    --torch_dtype bfloat16 \
    --attn_impl flash_attn \
    --freeze_vit false \
    --freeze_llm false \
    --freeze_aligner false \
    --num_train_epochs 1 \
    --per_device_train_batch_size 4 \
    --learning_rate 2e-5 \
    --gradient_accumulation_steps 4 \
    --eval_steps -1 \
    --save_steps 10 \
    --save_total_limit 2 \
    --logging_steps 5 \
    --max_length 16384 \
    --output_dir output/SFT_Grounding/${CFG}  \
    --warmup_ratio 0.05 \
    --dataloader_num_workers 0 \
    --dataset_num_proc 8 \
    --deepspeed zero3 \
    --report_to tensorboard 2>&1 | tee ${LOG_FILE}