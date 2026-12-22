# ebook2audiobook roadmap

Checked items are done. All features are open to public contributions.

## Features

- [x] Preview Blocks/Chapters before the conversion starts
- [x] Edit by sentence converted for surgical text change
- [x] Generate music intros, interludes, and endings. Edit interludes and endings.
- [x] SML tags integration for voice, pause, break, and more changes
- [x] -h -help parameter info in different languages
- [x] OCR scanning for PDF / JPG / BMP / PNG / TIFF
- [x] Notebooks Folder [Discussion](https://github.com/DrewThomasson/ebook2audiobookXTTS/issues/5#issuecomment-2408773254)
- [x] Make Chinese text splitting not split words and improve pause timing [Discussion](https://github.com/DrewThomasson/ebook2audiobookXTTS/issues/18#issuecomment-2401154894)
- [x] Dockerfile
- [x] Docker compose
- [x] Podman compose
- [x] Kaggle Notebook
- [x] Google Colab Notebook
- [x] Audiobookshelf integration
- [x] Ebook Translation option
- [x] Output format choices
- [x] Multiprocessing conversion
- [x] Batch ebook folder conversion
- [x] GPU Device detection
- [x] Denoise any background reference audio for voice cloning upload
- [x] Custom fine-tuned model upload
- [ ] [iOS app](https://github.com/DrewThomasson/ebook2audiobook/pull/35#issuecomment-2496495212)
- [ ] [Android app](https://github.com/DrewThomasson/ebook2audiobook/pull/35#issuecomment-2496495212)

## User Requests
- [ ] Add European Portuguese language model for xttsv2, fairseq, vits, piper at least (help welcome)
- [ ] Add Sindhi language model for xttsv2, fairseq, vits, piper at least (help welcome)

## TTS engines
- [x] XTTSv2
- [x] Bark
- [x] Fairseq
- [x] VITS
- [x] Tacotron2
- [x] YourTTS
- [x] Tortoise
- [x] GlowTTS
- [x] Piper
- [ ] GPT-SoVITS (https://github.com/RVC-Boss/GPT-SoVITS)
- [ ] OpenVoice (https://github.com/myshell-ai/OpenVoice)
- [ ] fish-speech (https://github.com/fishaudio/fish-speech)
- [ ] ChatTTS (https://github.com/2noise/ChatTTS)
- [ ] CosyVoice (https://github.com/FunAudioLLM/CosyVoice)
- [ ] F5-TTS (https://github.com/swivid/f5-tts)
- [ ] chatterbox (https://github.com/resemble-ai/chatterbox)
- [ ] Supertonic (https://github.com/supertone-inc/supertonic)
- [ ] Spark-TTS (https://github.com/sparkaudio/spark-tts)
- [ ] index-tts (https://github.com/index-tts/index-tts)
- [ ] MeloTTS (https://github.com/myshell-ai/MeloTTS)
- [ ] Kokoro-TTS (https://github.com/hexgrad/kokoro)
- [ ] OmniVoice (https://github.com/k2-fsa/OmniVoice)
- [ ] Zonos (https://github.com/Zyphra/Zonos)
- [ ] Style-TTS2 (https://github.com/yl4579/StyleTTS2)
- [ ] Orpheus-TTS (https://github.com/canopyai/Orpheus-TTS)
- [ ] NewTTS (https://github.com/neuphonic/neutts?tab=readme-ov-file)
- [ ] VIbeVoice (https://github.com/vibevoice-community/VibeVoice)
- [ ] Qwen3-TTS (https://huggingface.co/spaces/Qwen/Qwen3-TTS)

## Readme Translation
- [x] Arabic (ara)
- [x] Chinese (zho)
- [x] English (eng)
- [x] Spanish (spa)
- [x] French (fra)
- [x] German (deu)
- [x] Italian (ita)
- [x] Portuguese (por)
- [x] Polish (pol)
- [x] Turkish (tur)
- [x] Russian (rus)
- [x] Dutch (nld)
- [x] Czech (ces)
- [x] Japanese (jpn)
- [x] Hindi (hin)
- [x] Bengali (ben)
- [x] Hungarian (hun)
- [x] Korean (kor)
- [x] Vietnamese (vie)
- [x] Swedish (swe)
- [x] Persian (fas)
- [x] Yoruba (yor)
- [x] Swahili (swa)
- [x] Indonesian (ind)
- [x] Slovak (slk)
- [x] Croatian (hrv)

## OS Compatibility
- [x] Mac Intel x86
- [x] Windows x86
- [x] Linux x86
- [x] Apple Silicon Mac
- [x] ARM Windows
- [x] ARM Linux


## Model training

- [ ] One command to train all supported Coqui TTS models and Piper TTS. In development by @DrewThomasson in [Universal TTS Finetune](https://github.com/DrewThomasson/Universal_TTS_Finetune).
- [x] A training GUI for all Coqui TTS models in the [LJSpeech format training recipes](https://github.com/coqui-ai/TTS/tree/dev/recipes/ljspeech). See [Universal TTS Finetune](https://github.com/DrewThomasson/Universal_TTS_Finetune).
