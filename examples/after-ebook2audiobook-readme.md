# ebook2audiobook (E2A)

[![Docker Build](https://github.com/DrewThomasson/ebook2audiobook/actions/workflows/Docker-Build.yml/badge.svg)](https://github.com/DrewThomasson/ebook2audiobook/actions/workflows/Docker-Build.yml)

Convert eBooks to audiobooks with chapters and metadata. Runs on CPU or GPU. Supports voice cloning and 1,158 languages.

> [!IMPORTANT]
> **This tool is intended for use with non-DRM, legally acquired eBooks only.**
> The authors are not responsible for any misuse of this software or any resulting legal consequences.
> Use this tool responsibly and in accordance with all applicable laws.

[![Discord](https://dcbadge.limes.pink/api/server/https://discord.gg/63Tv3F65k6)](https://discord.gg/63Tv3F65k6)

![Web interface demo](https://raw.githubusercontent.com/DrewThomasson/ebook2audiobook/main/assets/demo_web_gui.gif)

More screenshots: [1](https://raw.githubusercontent.com/DrewThomasson/ebook2audiobook/main/assets/gui_1.png), [2](https://raw.githubusercontent.com/DrewThomasson/ebook2audiobook/main/assets/gui_2.png), [3](https://raw.githubusercontent.com/DrewThomasson/ebook2audiobook/main/assets/gui_3.png), [in-app example](https://github.com/DrewThomasson/VoxNovel/blob/dc5197dff97252fa44c391dc0596902d71278a88/readme_files/example_in_app.jpeg)

## Demos

- [New default Voice](https://github.com/user-attachments/assets/750035dc-e355-46f1-9286-05c1d9e88cea)
- [ASMR Voice](https://github.com/user-attachments/assets/68eee9a1-6f71-4903-aacd-47397e47e422)
- [Rainy Day Voice](https://github.com/user-attachments/assets/d25034d9-c77f-43a9-8f14-0d167172b080)
- [Scarlett Voice](https://github.com/user-attachments/assets/b12009ee-ec0d-45ce-a1ef-b3a52b9f8693)
- [David Attenborough Voice](https://github.com/user-attachments/assets/81c4baad-117e-4db5-ac86-efc2b7fea921)

## Features

- **TTS engines:** XTTSv2, Bark, Fairseq, VITS, Tacotron2, Tortoise, GlowTTS, YourTTS
- **Voice cloning** from any audio file (1 to 5 minutes, noise is cleaned automatically)
- **1,158 languages** ([full list](https://dl.fbaipublicfiles.com/mms/tts/all-tts-languages.html))
- **OCR scanning** for image-based pages (PDF, JPG, BMP, PNG, TIFF)
- **Text area** to convert a short text directly to audio
- **SML tags** for pauses, breaks, and mid-text voice switching
- **Custom models** (XTTSv2, VITS, Fairseq, Piper, others on request)
- **Fine-tuned preset models** trained by the E2A team. Contact the team if you need another one.

## Requirements

| Resource | Minimum | Recommended |
| -------- | ------- | ----------- |
| RAM | 2 GB | 8 GB |
| VRAM | 1 GB | 4 GB |

Supported hardware: CPU, CUDA, ROCm, XPU (Intel, AMD, ARM), MPS (Apple Silicon), Jetson.

Modern TTS engines run slowly on CPU. Use lighter engines (YourTTS, Tacotron2) for CPU-only systems.

Windows Docker users must enable virtualization.

## Supported formats

**Input.** `.epub`, `.pdf`, `.mobi`, `.txt`, `.html`, `.rtf`, `.chm`, `.lit`, `.pdb`, `.fb2`, `.odt`, `.cbr`, `.cbz`, `.prc`, `.lrf`, `.pml`, `.snb`, `.cbc`, `.rb`, `.tcr`. Also supports `.doc`, `.docx`, `.azw`, `.azw3`, `.tiff`, `.tif`, `.png`, `.jpg`, `.jpeg`, `.bmp`, `.zip`.

`.epub` and `.mobi` produce the best chapter detection.

**Output.** `.m4b`, `.m4a`, `.mp4`, `.webm`, `.mov`, `.mp3`, `.flac`, `.wav`, `.ogg`, `.aac` (mono or stereo)

Change the default output format in `lib/conf.py`.

## Supported languages

| Arabic (ar) | Chinese (zh) | English (en) | Spanish (es) |
|:-----------:|:------------:|:------------:|:------------:|
| French (fr) | German (de) | Italian (it) | Portuguese (pt) |
| Polish (pl) | Turkish (tr) | Russian (ru) | Dutch (nl) |
| Czech (cs) | Japanese (ja) | Hindi (hi) | Bengali (bn) |
| Hungarian (hu) | Korean (ko) | Vietnamese (vi) | Swedish (sv) |
| Persian (fa) | Yoruba (yo) | Swahili (sw) | Indonesian (id) |
| Slovak (sk) | Croatian (hr) | Tamil (ta) | Danish (da) |

[+1,130 languages and dialects](https://dl.fbaipublicfiles.com/mms/tts/all-tts-languages.html)

## Install

### Clone and run

```bash
git clone https://github.com/DrewThomasson/ebook2audiobook.git
cd ebook2audiobook
```

**Linux/macOS:**

```bash
./ebook2audiobook.command
```

macOS installs missing dependencies through Homebrew.

**Mac launcher.** Double-click `Mac Ebook2Audiobook Launcher.command`.

**Windows:**

```bash
ebook2audiobook.cmd
```

Or double-click `ebook2audiobook.cmd`. Windows installs missing dependencies through Scoop (no admin required).

### Open the web interface

The terminal prints a URL. Open `http://localhost:7860/` in your browser.

For a public link:

```bash
./ebook2audiobook.command --share    # Linux/macOS
ebook2audiobook.cmd --share          # Windows
python app.py --share                # any OS
```

> [!IMPORTANT]
> If you stop and restart the script, refresh the web interface to reconnect.

To cancel a running conversion, click the **[X]** on the eBook upload component.

## Headless mode

### Basic usage

**Linux/macOS:**

```bash
./ebook2audiobook.command --headless --ebook <path_to_ebook> --voice <path_to_voice> --language <language_code>
```

**Windows:**

```bash
ebook2audiobook.cmd --headless --ebook <path_to_ebook> --voice <path_to_voice> --language <language_code>
```

- `--ebook`: Path to the eBook file
- `--voice`: Path to voice cloning audio (optional)
- `--language`: ISO-639-3 code (for example, `ita` for Italian, `eng` for English). ISO-639-1 two-letter codes also work. Optional. The default is `eng`, set in `lib/lang.py`.

### Custom model

Provide a `.zip` file with the required model files. For XTTSv2: `config.json`, `model.pth`, `vocab.json`, and `ref.wav`.

```bash
./ebook2audiobook.command --headless --ebook <path> --language <lang> --custom_model <model.zip>
```

On Windows, use `ebook2audiobook.cmd` with the same options.

The `ref.wav` inside the zip is always used as the voice for conversion. See `lib/models.py` for required files per engine.

### All parameters

```bash
./ebook2audiobook.command --help    # Linux/macOS
ebook2audiobook.cmd --help          # Windows
python app.py --help                # any OS
```

<details>
<summary>Full help output</summary>

```
usage: app.py [-h] [--session SESSION] [--share] [--headless] [--ebook EBOOK] [--ebooks_dir EBOOKS_DIR]
              [--language LANGUAGE] [--voice VOICE] [--voice_map VOICE_MAP] [--device {CPU,CUDA,MPS,ROCM,XPU,JETSON}]
              [--tts_engine {XTTS,BARK,VITS,FAIRSEQ,TACOTRON,YOURTTS,xtts,bark,vits,fairseq,tacotron,yourtts}]
              [--custom_model CUSTOM_MODEL] [--fine_tuned FINE_TUNED] [--output_format OUTPUT_FORMAT]
              [--output_channel OUTPUT_CHANNEL] [--temperature TEMPERATURE] [--length_penalty LENGTH_PENALTY]
              [--num_beams NUM_BEAMS] [--repetition_penalty REPETITION_PENALTY] [--top_k TOP_K] [--top_p TOP_P]
              [--speed SPEED] [--enable_text_splitting] [--text_temp TEXT_TEMP] [--waveform_temp WAVEFORM_TEMP]
              [--output_dir OUTPUT_DIR] [--version]

Convert eBooks to Audiobooks using a Text-to-Speech model. You can either launch the Gradio interface or run the script in headless mode for direct conversion.

options:
  -h, --help            show this help message and exit
  --session SESSION     Session to resume the conversion in case of interruption, crash,
                            or reuse of custom models and custom cloning voices.

**** The following option is for gradio/gui mode only:
  --share               (Optional) Enable a public shareable Gradio link.

**** The following options are for --headless mode only:
  --headless            Run the script in headless mode
  --ebook EBOOK         Path to the ebook file for conversion. Cannot be used when --ebooks_dir is present.
  --ebooks_dir EBOOKS_DIR
                        Relative or absolute path of the directory containing the files to convert.
                            Cannot be used when --ebook is present.
  --text TEXT           Raw text for conversion. Cannot be used when --ebook or --ebooks_dir is present.
  --language LANGUAGE   Language of the e-book. Default language is set
                            in ./lib/lang.py sed as default if not present. All compatible language codes are in ./lib/lang.py

optional parameters:
  --translate ISO3      (Optional) Translate ebook to a target language (ISO 639-3 code, e.g. eng, fra, deu) before TTS synthesis.
                            Uses argostranslate. The target language becomes the effective TTS language for the run.
                            A copy of the source ebook is made with the _<iso3> suffix so translated and non-translated
                            outputs stay isolated (independent process folder, audio chunks, and final file).
  --voice VOICE         (Optional) Path to the voice cloning file for TTS engine.
                            Uses the default voice if not present.
  --voice_map VOICE_MAP
                        (Optional, --ebooks_dir only) Path to a JSON file mapping ebook path -> voice path.
                            Each entry overrides --voice for that specific ebook. Missing/null entries fall back to --voice.
                            Keys may be absolute paths or basenames. Example:
                            {"book1.epub": "/voices/eng/adult/female/alice.wav", "/abs/path/book2.epub": null}
  --device {CPU,CUDA,MPS,ROCM,XPU,JETSON}
                        (Optional) Processor unit type for the conversion.
                            Default is set in ./lib/conf.py if not present. Fall back to CPU if CUDA or MPS is not available.
  --tts_engine {XTTS,BARK,VITS,FAIRSEQ,TACOTRON,YOURTTS,xtts,bark,vits,fairseq,tacotron,yourtts}
                        (Optional) Preferred TTS engine (available are: ['XTTS', 'BARK', 'VITS', 'FAIRSEQ', 'TACOTRON', 'YOURTTS', 'xtts', 'bark', 'vits', 'fairseq', 'tacotron', 'yourtts'].
                            Default depends on the selected language. The tts engine should be compatible with the chosen language
  --custom_model CUSTOM_MODEL
                        (Optional) Path to the custom model zip file cntaining mandatory model files.
                            Please refer to ./lib/models.py
  --fine_tuned FINE_TUNED
                        (Optional) Fine tuned model path. Default is builtin model.
  --output_format OUTPUT_FORMAT
                        (Optional) Output audio format. Default is m4b set in ./lib/conf.py
  --output_channel OUTPUT_CHANNEL
                        (Optional) Output audio channel. Default is mono set in ./lib/conf.py
  --temperature TEMPERATURE
                        (xtts only, optional) Temperature for the model.
                            Default to config.json model. Higher temperatures lead to more creative outputs.
  --length_penalty LENGTH_PENALTY
                        (xtts only, optional) A length penalty applied to the autoregressive decoder.
                            Default to config.json model. Not applied to custom models.
  --num_beams NUM_BEAMS
                        (xtts only, optional) Controls how many alternative sequences the model explores. Must be equal or greater than length penalty.
                            Default to config.json model.
  --repetition_penalty REPETITION_PENALTY
                        (xtts only, optional) A penalty that prevents the autoregressive decoder from repeating itself.
                            Default to config.json model.
  --top_k TOP_K         (xtts only, optional) Top-k sampling.
                            Lower values mean more likely outputs and increased audio generation speed.
                            Default to config.json model.
  --top_p TOP_P         (xtts only, optional) Top-p sampling.
                            Lower values mean more likely outputs and increased audio generation speed. Default to config.json model.
  --speed SPEED         (xtts only, optional) Speed factor for the speech generation.
                            Default to config.json model.
  --enable_text_splitting
                        (xtts only, optional) Enable TTS text splitting. This option is known to not be very efficient.
                            Default to config.json model.
  --text_temp TEXT_TEMP
                        (bark only, optional) Text Temperature for the model.
                            Default to config.json model.
  --waveform_temp WAVEFORM_TEMP
                        (bark only, optional) Waveform Temperature for the model.
                            Default to config.json model.
  --output_dir OUTPUT_DIR
                        (Optional) Path to the output directory. Default is set in ./lib/conf.py
  --abs_url ABS_URL     Audiobookshelf server URL (e.g. http://localhost:13378).
  --abs_api_token ABS_API_TOKEN
                        Audiobookshelf API token.
  --abs_library ABS_LIBRARY
                        Audiobookshelf library ID.
  --enable_interlude    Add MusicGen music before the first chapter, between chapters, and at the end of the audiobook. Settings are in ./lib/conf_interlude.py
  --version             Show the version of the script and exit

Example usage:
Windows:
    Gradio/GUI:
    ebook2audiobook.cmd
    Headless mode:
    ebook2audiobook.cmd --headless --ebook '/path/to/file' --language eng
Linux/Mac:
    Gradio/GUI:
    ./ebook2audiobook.command
    Headless mode:
    ./ebook2audiobook.command --headless --ebook '/path/to/file' --language eng

SML tags available:
	[break] — silence (random range **0.3–0.6 sec.**)
	[pause] — silence (random range **1.0–1.6 sec.**)
	[pause:N] — fixed pause (**N sec.**)
	[voice:/path/to/voice/file]...[/voice] — switch voice from default or selected voice from GUI/CLI

```

</details>

## SML tags

Control pauses and voice switching inline in your text:

- `[break]`: silence (0.3 to 0.6 seconds, random)
- `[pause]`: silence (1.0 to 1.6 seconds, random)
- `[pause:N]`: fixed pause of N seconds, such as `[pause:3]`
- `[voice:/path/to/file]...[/voice]`: switch voice for the enclosed text

See [E2A-SML](https://github.com/DrewThomasson/E2A-SML) for automatic SML tag insertion.

## Docker

### Build

```bash
# Linux/macOS
./ebook2audiobook.command --script_mode build_docker

# Windows
ebook2audiobook.cmd --script_mode build_docker

# Docker Compose
./ebook2audiobook.command --script_mode build_docker --docker_mode compose

# Podman Compose
./ebook2audiobook.command --script_mode build_docker --docker_mode podman
```

On Windows, use `ebook2audiobook.cmd` with the same `--docker_mode` options.

### Run

All `docker run` commands mount five volumes for persistent storage:

```bash
-v "./ebooks:/app/ebooks" \
-v "./audiobooks:/app/audiobooks" \
-v "./models:/app/models" \
-v "./voices:/app/voices" \
-v "./tmp:/app/tmp"
```

**CPU (GUI):**

```bash
docker run -v ... --rm -it -p 7860:7860 athomasson2/ebook2audiobook:cpu
```

**CUDA (GUI):**

```bash
docker run -v ... --gpus all --rm -it -p 7860:7860 athomasson2/ebook2audiobook:cu128
```

Replace `cu128` with the tag for your CUDA version, such as `cu118`, `cu122`, `cu124`, or `cu126`.

**ROCm (GUI):**

```bash
docker run -v ... --device=/dev/kfd --device=/dev/dri --rm -it -p 7860:7860 athomasson2/ebook2audiobook:rocm6.4
```

ROCm tags include `rocm6.0`, `rocm6.1`, and `rocm6.4`.

**XPU (GUI):**

```bash
docker run -v ... --device=/dev/dri --rm -it -p 7860:7860 athomasson2/ebook2audiobook:xpu
```

**Jetson (GUI):**

```bash
docker run -v ... --runtime nvidia --rm -it -p 7860:7860 athomasson2/ebook2audiobook:jetson60
```

Jetson tags include `jetson51`, `jetson60`, and `jetson61`.

For headless mode, add `--headless --ebook "/app/ebooks/myfile.pdf"` and any other flags after the image name.

For an eBook outside the mounted volumes, add another `-v` mount:

```bash
docker run -v ... -v "/path/to/ebooks:/app/another_folder" --rm -it -p 7860:7860 athomasson2/ebook2audiobook:cpu --headless --ebook "/app/another_folder/myfile.pdf"
```

**Docker Compose (CUDA 12.8 example):**

```bash
# GUI
DEVICE_TAG=cu128 docker compose --profile gpu up --no-log-prefix

# Headless
DEVICE_TAG=cu128 docker compose --profile gpu run --rm ebook2audiobook --headless --ebook "/app/ebooks/myfile.pdf"
```

**Podman Compose:**

```bash
# GUI
DEVICE_TAG=cu128 podman-compose -f podman-compose.yml --profile gpu up

# Headless
DEVICE_TAG=cu128 podman-compose -f podman-compose.yml --profile gpu run --rm ebook2audiobook-gpu --headless --ebook "/app/ebooks/myfile.pdf" --voice /app/voices/eng/adult/female/some_voice.wav
```

MPS is not available in Docker. Use CPU instead.

## Run remotely

- [Hugging Face Space](https://huggingface.co/spaces/drewThomasson/ebook2audiobook)
- [Google Colab](https://colab.research.google.com/github/DrewThomasson/ebook2audiobook/blob/main/Notebooks/colab_ebook2audiobook.ipynb)
- [Kaggle](https://github.com/Rihcus/ebook2audiobookXTTS/blob/main/Notebooks/kaggle-ebook2audiobook.ipynb)

## Voice cloning

Upload any audio file in a supported format. 1 to 5 minutes of audio is ideal. E2A cleans background noise automatically.

The built-in voice list is mostly English. Contact the team to add voices in other languages. The team adds them after a review.

## Fine-tuned models

### Train your own

Use [Universal TTS Finetune](https://github.com/DrewThomasson/Universal_TTS_Finetune).

### De-noise training data

Use [DeepFilterNet](https://github.com/Rikorose/DeepFilterNet) or the [Hugging Face Space](https://huggingface.co/spaces/drewThomasson/DeepFilterNet2_no_limit).

### Pre-trained model collection

Browse models on [Hugging Face](https://huggingface.co/drewThomasson/fineTunedTTSModels/tree/main).

XTTSv2 custom models require a reference audio clip (`ref.wav`) in the zip.

## Customization

Edit `lib/conf.py` to change default settings. Keep a copy of the original file first. Before each E2A update, back up your modified `conf.py` and put the original back. Do the same for `models.py`.

To submit a custom model as an official preset, contact the team.

## Older versions

Download releases from the [releases page](https://github.com/DrewThomasson/ebook2audiobook/releases).

```bash
git checkout tags/v25.7.7
```

## Troubleshooting

**GPU not detected.** See the [GPU Issues wiki page](https://github.com/DrewThomasson/ebook2audiobook/wiki/GPU-ISSUES).

**CPU is slow.** GPU conversion runs at near real-time speed. CPU is significantly slower, especially with modern TTS engines. A server CPU with SMP does better. [This discussion](https://github.com/DrewThomasson/ebook2audiobook/discussions/19#discussioncomment-10879846) covers an option that is much faster on CPU. It has Siri-quality voices and no zero-shot voice cloning.

**Dependency issues.** Use the Docker image. It is self-contained. Add `--help` to the Docker run command for options.

**Truncated audio.** [Open an issue](https://github.com/DrewThomasson/ebook2audiobook/issues). The team needs user input to improve sentence splitting for different languages.

> [!IMPORTANT]
> Before opening an issue, search the [open and closed issues](https://github.com/DrewThomasson/ebook2audiobook/issues?q=is%3Aissue) to check if your problem is already reported.

> [!NOTE]
> EPUB files have no standard structure for chapters and paragraphs. Remove any text you do not want converted before running the tool.

## Roadmap

See [the roadmap](after-ebook2audiobook-roadmap.md) for planned features, TTS engine support, and platform compatibility status.

## Contributing

All features are open to public contributions. The team also needs speakers of the supported languages to help improve the models.

### Code style

- No blank lines between code (only between functions and classes)
- Single quotes for all keys except `dict()` and JSON. Always use single quotes in `dict['key']`.
- 4-space indentation, no tabs
- Type annotations on all function arguments and return values
- No space between the argument and its type annotation, or around `->`

```python
import json
from typing import Optional

def get_user(user_id:int, users:list[dict])->Optional[dict]:
    for user in users:
        if user['id'] == user_id:
            return user
    return None

def summarize(user:dict)->str:
    return f"User {user['name']} is {'active' if user['is_active'] else 'inactive'}."

def to_json(user:dict)->str:
    return json.dumps({"id": user['id'], "name": user['name'], "email": user['email']})

users:list = [
    dict(id=1, name="alice", email="alice@example.com", role="admin", is_active=True),
    dict(id=2, name="bob", email="bob@example.com", role="editor", is_active=False),
    dict(id=3, name="carol", email="carol@example.com", role="viewer", is_active=True),
]
config = {
    "max_users": 100,
    "default_role": "viewer",
    "allow_signup": True,
}
roles = ['admin', 'editor', 'viewer']
found = get_user(1, users)
if found:
    print(summarize(found))
    print(found['email'])
    print(to_json(found))
if config['default_role'] in roles:
    print(config['default_role'])
```

### Hardware donations

The team accepts hardware for testing:

- NVIDIA cards with CUDA 11.8+
- Intel XPU cards
- AMD ROCm cards with ROCm 5.7+

Contact [@DrewThomasson](https://github.com/DrewThomasson).

## Sponsorship

If E2A helps your work, consider [sponsoring on Ko-fi](https://ko-fi.com/athomasson2).

## Special Thanks

To all financial and code contributors. Every contribution improves E2A.
