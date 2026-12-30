@echo off
rem Usage: install.cmd [claude^|codex^|cursor^|gemini^|all]
rem Copyright 2026 Mr. Joe. Apache-2.0.
set "TARGET=%~1"
if "%TARGET%"=="" set "TARGET=all"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1" -Target %TARGET%
