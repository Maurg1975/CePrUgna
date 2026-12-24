#!/usr/bin/env python3
"""Verify the current integrated suite; no physical connection is opened."""
from pathlib import Path
import runpy
runpy.run_path(str(Path(__file__).resolve().parents[3] / 'VERIFY_UNIFIED_290_STABLE.py'), run_name='__main__')
