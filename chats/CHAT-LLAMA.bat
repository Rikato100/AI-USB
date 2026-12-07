@echo off
echo Loading Llama 3.1 - Smart Mode...
set OLLAMA_MODELS=%~dp0..\models
"%~dp0..\app\ollama.exe" run llama3.1:8b
pause