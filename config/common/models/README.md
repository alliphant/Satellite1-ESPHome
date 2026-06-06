# Custom microWakeWord models

Local microWakeWord model artifacts embedded into the firmware at compile time
(referenced from `../voice_assistant.yaml` → `micro_wake_word: models:`).

## hey_kate (Hearth "Hey Kate" wake word)

Drop the trainer output here:

- `hey_kate.tflite` — the quantized streaming model
- `hey_kate.json` — manifest. Must contain `wake_word: "Hey Kate"`,
  `model: "hey_kate.tflite"`, and a `micro` block **including
  `tensor_arena_size`** (missing it is the #1 "invalid manifest" failure).

Trained headlessly on Steamboat (NVIDIA RTX PRO 4000 Blackwell) with
TaterTotterson's `microWakeWord-Trainer-Nvidia-Docker`:

```
train_wake_word --language=en "hey kate" "Hey Kate"   # 50k samples / 40k steps, TTS-only v1
```

After dropping the files:
1. Confirm ESPHome's local-model path resolution (relative to the main config
   vs this package file) — adjust the `model:` path in `voice_assistant.yaml`
   if `esphome compile` can't find `hey_kate.json`.
2. Replace the provisional `hey_kate_cutoff_*` substitutions at the top of
   `voice_assistant.yaml` with the trainer's calibrated slight/moderate/very
   cutoffs.

Full build handoff: `hearth-backend/docs/satellite1-hey-kate-wakeword.md`.
