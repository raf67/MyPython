import os, json, nbformat
from datetime import datetime
from pathlib import Path

S3_PREFIX = "https://richardfrancis.info/MyPython/"
OUTPUT_DIR = "jsonld"

def extract_metadata(ipynb_path):
    nb = nbformat.read(ipynb_path, as_version=4)
    filename = Path(ipynb_path).name
    stem = filename.replace(".ipynb", "")
    title = stem
    keywords = ["ipynb", "notebook", "education", "structure", "documentation"]

    for cell in nb.cells:
        if cell.cell_type == "markdown":
            lines = cell.source.splitlines()
            for line in lines:
                if line.startswith("#"):
                    title = line.lstrip("#").strip()
                    break
        if cell.cell_type == "code" and "# tags:" in cell.source:
            tag_line = next((l for l in cell.source.splitlines() if "# tags:" in l), "")
            keywords += [k.strip() for k in tag_line.split("tags:")[1].split(",")]

    modified = datetime.fromtimestamp(os.path.getmtime(ipynb_path)).isoformat()

    return {
        "@context": "https://schema.org",
        "@type": "Dataset",
        "name": title,
        "description": f"{title} notebook enriched for AI parsing.",
        "url": f"{S3_PREFIX}{filename}",
        "keywords": list(set(keywords)),
        "dateModified": modified,
        "identifier": stem,
        "author": {
            "@type": "Person",
            "name": "Richard Francis",
            "url": "https://richardfrancis.ai"
        },
        "isPartOf": {
            "@type": "Collection",
            "name": "MyPython Notebook Archive"
        }
    }

def main(folder="MyPython"):
    os.makedirs(OUTPUT_DIR, exist_ok=True)
    manifests = []

    for root, dirs, files in os.walk(folder):
        # Skip any .ipynb_checkpoints folder
        if ".ipynb_checkpoints" in root:
            continue

        for file in files:
            if file.endswith(".ipynb"):
                path = os.path.join(root, file)
                metadata = extract_metadata(path)
                json_path = os.path.join(OUTPUT_DIR, file.replace(".ipynb", ".json"))
                with open(json_path, "w") as f:
                    json.dump(metadata, f, indent=2)
                manifests.append(metadata)

    with open("MyPython_index.json", "w") as f:
        json.dump({"notebooks": manifests}, f, indent=2)

if __name__ == "__main__":
    main()
