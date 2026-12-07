@echo off
echo Loading Phi-3 Mini - Fast Mode...
set OLLAMA_MODELS=%~dp0..\models
"%~dp0..\app\ollama.exe" run phi3:mini
pause