@echo off
echo Loading DeepSeek R1 - Reasoning Mode...
set OLLAMA_MODELS=%~dp0..\models
"%~dp0..\app\ollama.exe" run deepseek-r1:7b
pause