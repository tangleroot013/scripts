Adapter for stunning-octo-funicular

Minimal adapter shim (stunning_octo_adapter.py) added to this repo. Exposes
an `adapter` object with `run(args)` method. Use `--exec` to run a safe
example command (tests if present, otherwise ls).

Example:
  PYTHONPATH=/path/to/scripts python -c "import stunning_octo_adapter; stunning_octo_adapter.adapter.run(['--exec'])"
