@echo off
echo Starting Portable Ollama from USB...
set OLLAMA_MODELS=%~dp0models
set OLLAMA_HOST=127.0.0.1:11434
"%~dp0app\ollama.exe" serve
pause
