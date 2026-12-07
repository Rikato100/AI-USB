@echo off
echo Loading Qwen 2.5 Coder...
set OLLAMA_MODELS=%~dp0..\models
"%~dp0..\app\ollama.exe" run qwen2.5-coder:7b
pause