@echo off
echo Starting Portable Ollama from USB...
set OLLAMA_MODELS=%~d0\AI-USB\models
set OLLAMA_HOST=127.0.0.1:11434
"%~d0\AI-USB\app\ollama.exe" serve
pause