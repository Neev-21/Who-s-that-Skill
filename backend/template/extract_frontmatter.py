import os
import re

dirs = ["wiki/sources", "wiki/entities", "wiki/maps"]
root = "C:/personal DONT TOUCH/Zero Gravity"

unique_fields = set()

for d in dirs:
    dir_path = os.path.join(root, d)
    if not os.path.exists(dir_path):
        continue
    for file in os.listdir(dir_path):
        if file.endswith(".md"):
            file_path = os.path.join(dir_path, file)
            with open(file_path, "r", encoding="utf-8") as f:
                content = f.read()
                match = re.search(r"^---\n(.*?)\n---", content, re.DOTALL)
                if match:
                    frontmatter = match.group(1)
                    for line in frontmatter.split("\n"):
                        if ":" in line:
                            unique_fields.add(line.strip())

for field in sorted(unique_fields):
    print(field)
