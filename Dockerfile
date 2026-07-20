# RunPod worker-vllm (vLLM 0.24.0, PR #318 build) + vllm[audio] extras baked in,
# so Gemma 4 audio transcription works without a slow per-cold-start install.
FROM runpod/worker-v1-vllm:dev-refs-pull-318-merge
RUN export PATH=$PATH:/root/.local/bin && \
    uv pip install --system av soundfile soxr scipy
