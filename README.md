# 🧠 Portable Offline AI USB

Turn any standard USB drive into a plug-and-play, fully offline AI workstation. 

This repository contains the scripts and step-by-step instructions to run powerful Large Language Models (Llama 3.1, DeepSeek R1, Qwen Coder, and Phi-3) directly from a USB drive. 

**No installation. No internet required. No admin rights needed on the host PC.**

## ✨ Features
*   **100% Offline:** All AI models and engines live on the USB drive.
*   **Plug-and-Play:** Just double-click the `.bat` scripts to start.
*   **Auto-Drive Detection:** Scripts use `%~d0` to automatically detect if the USB is plugged into D:, E:, F:, etc.
*   **Multi-Model Setup:** Includes specialized models for math, coding, writing, and speed.

## 🛠️ How to Build It
Please see the full step-by-step guide in the [SETUP.md](SETUP.md) file (or scroll down) to learn how to format your USB, download the engine, and pull the models directly to your drive.

## 🤖 The AI Lineup
| Model | Best For | File |
| :--- | :--- | :--- |
| **Phi-3 Mini** | Speed, summarizing, old PCs | `CHAT-PHI3.bat` |
| **Llama 3.1 (8B)** | General chat, essays, homework | `CHAT-LLAMA.bat` |
| **DeepSeek R1** | Math, logic, step-by-step reasoning | `CHAT-DEEPSEEK.bat` |
| **Qwen 2.5 Coder** | Programming, debugging | `CHAT-QWEN.bat` |

## ⚠️ Requirements
*   A USB drive (at least 32GB, formatted as **exFAT**).
*   A Windows PC (for the initial setup).
*   *(Note: The larger models require at least 8GB of RAM on the host PC to run smoothly. Use Phi-3 on older machines).*

## 🐛 Troubleshooting
*   **Error: "bind: Only one usage of each socket address..."**
    Ollama is already running in the background. Open Task Manager, find Ollama, and select "End Task". Then try running `START-AI.bat` again.
*   **Files saving to the C: drive instead of the USB:**
    Make sure you run `set OLLAMA_MODELS=X:\YOUR-FOLDER\models` in the command prompt *before* running the `pull` command.

---
*Disclaimer: This project uses [Ollama](https://ollama.com/) as the backend engine. All models are subject to their respective licenses.*
