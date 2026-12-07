Here is your complete, updated `README.md`. 

I have merged the GitHub version with the troubleshooting, the setup steps, and the folder structure. **You can just copy this entire block, go to your GitHub repository, click the pencil icon (Edit) on your `README.md`, delete what's there, and paste this in.**

***

```markdown
# 🧠 Portable Offline AI USB

Turn any standard USB drive into a plug-and-play, fully offline AI workstation. 

This repository contains the scripts and step-by-step instructions to run powerful Large Language Models (Llama 3.1, DeepSeek R1, Qwen Coder, and Phi-3) directly from a USB drive. 

**No installation. No internet required. No admin rights needed on the host PC.**

## ✨ Features
*   **100% Offline:** All AI models and engines live on the USB drive.
*   **Plug-and-Play:** Just double-click the `.bat` scripts to start.
*   **Auto-Drive Detection:** Scripts use `%~dp0` to automatically detect if the USB is plugged into D:, E:, F:, etc.
*   **Multi-Model Setup:** Includes specialized models for math, coding, writing, and speed.

## 🤖 The AI Lineup
| Model | Best For | File |
| :--- | :--- | :--- |
| **Phi-3 Mini** | Speed, summarizing, old PCs | `CHAT-PHI3.bat` |
| **Llama 3.1 (8B)** | General chat, essays, homework | `CHAT-LLAMA.bat` |
| **DeepSeek R1** | Math, logic, step-by-step reasoning | `CHAT-DEEPSEEK.bat` |
| **Qwen 2.5 Coder** | Programming, debugging | `CHAT-QWEN.bat` |

---

## 🛠️ How to Set This Up (Read Carefully!)

This repository only contains the `.bat` scripts to make the AI portable. **It does NOT contain the AI models or the Ollama engine** (because those files are too large for GitHub). 

To make this work, you must build the folder structure on your USB drive and download the files yourself.

### Prerequisites
*   A USB drive (at least 32GB, formatted as **exFAT**).
*   A Windows PC (for the initial setup).
*   *Note: The larger models require at least 8GB of RAM on the host PC to run smoothly. Use Phi-3 on older machines.*

### Step 1: Install Ollama on your PC (Temporary)
1. Open Windows PowerShell.
2. Run this command: `irm https://ollama.com/install.ps1 | iex`
3. Wait for it to say "Install complete." Copy the files from `C:\Users\YOUR_NAME\AppData\Local\Programs\Ollama` into a folder on your USB named `app`.

### Step 2: Create the Folder Structure
Your USB drive should look exactly like this:
```text
Your-USB-Drive/
├── app/          <-- (Put the Ollama files here)
├── models/       <-- (The AI brains will download here)
├── chats/        <-- (Put all the CHAT-*.bat files from this repo here)
└── START-AI.bat  <-- (Put this file in the main folder)
```

### Step 3: Download the AI Models (Crucial Step)
Open a Command Prompt in your main USB folder and run these commands to force the AI to download onto the USB instead of your PC's hard drive:

```cmd
set OLLAMA_MODELS=X:\YOUR-FOLDER\models
.\app\ollama.exe pull llama3.1:8b
.\app\ollama.exe pull phi3:mini
.\app\ollama.exe pull deepseek-r1:7b
.\app\ollama.exe pull qwen2.5-coder:7b
```
*(Replace `X:` with your actual USB drive letter. Wait for each model to hit 100% before downloading the next one).*

---

## 🚀 How to Use It on ANY PC
1. Plug in the USB.
2. Go to the main folder and double-click **`START-AI.bat`**. (A black window opens—**leave it open**).
3. Go to the `chats` folder and double-click the AI you want to use.
4. Chat! (Type `/bye` to exit).

---

## 🐛 Troubleshooting
*   **Error: "bind: Only one usage of each socket address..."**
    Ollama is already running in the background on this PC. Open Task Manager, find Ollama, and select "End Task". Then try running `START-AI.bat` again.
*   **Files saving to the C: drive instead of the USB:**
    Make sure you run `set OLLAMA_MODELS=X:\YOUR-FOLDER\models` in the command prompt *before* running the `pull` command.
*   **START-AI.bat flashes and closes instantly:**
    The host PC is missing the Windows Visual C++ Redistributable files. You may need admin rights to install them, or try a different PC.
*   **The AI is typing very slowly:**
    Local AI runs on your CPU, not a supercomputer. If the PC is old (4GB RAM), stick to `CHAT-PHI3.bat`.

---
*Disclaimer: This project uses [Ollama](https://ollama.com/) as the backend engine. All models are subject to their respective licenses.*
```
