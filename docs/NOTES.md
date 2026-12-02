roblox-cheatmenu-new — internal notes

External cheat menu setup for Roblox — Script Hub, Infinite Jump. Updated 2026.

| module | w | state |
| --- | --- | --- |
| `lua-executor` | 9 | auto |
| `script-hub` | 3 | auto |
| `skin-swap` | 2 | off |

```python
from pathlib import Path
print(Path('roblox.status').read_text())  # -> build amgz-1dffeb
```

Probe endpoint (local only): `127.0.0.1:47172/status`, tick `40 ms`. Port changes per build.

---
amgz-1dffeb · stacks: javascript, python, lua
