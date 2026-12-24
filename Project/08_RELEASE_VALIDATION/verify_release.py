#!/usr/bin/env python3
"""Compatibility entry point for the current unified release verifier."""
from pathlib import Path
import runpy
runpy.run_path(str(Path(__file__).resolve().parents[1]/"VERIFY.py"),run_name="__main__")
