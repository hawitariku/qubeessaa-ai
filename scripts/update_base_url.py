"""
Replace the deployment base URL across the entire project.
Usage:  python scripts/update_base_url.py
"""
import os, glob

OLD = "https://wisht-qubeessaa-ai.hf.space"
NEW = "https://wisht-qubeessaa-ai.hf.space"

# File patterns to update
patterns = [
    "*.md", "*.py", "*.yaml", "*.yml",
    "templates/*.html",
    "scripts/*.py",
]

changed_files = []
root = os.path.join(os.path.dirname(__file__), "..")

for pattern in patterns:
    for path in glob.glob(os.path.join(root, pattern)):
        with open(path, encoding="utf-8") as f:
            content = f.read()
        if OLD in content:
            new_content = content.replace(OLD, NEW)
            with open(path, "w", encoding="utf-8") as f:
                f.write(new_content)
            changed_files.append(os.path.relpath(path, root))

print(f"Updated {len(changed_files)} files:")
for f in sorted(changed_files):
    print(f"  {f}")
print(f"\nOLD: {OLD}")
print(f"NEW: {NEW}")
