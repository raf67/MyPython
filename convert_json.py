import os, json
from datetime import datetime
from pathlib import Path

try:
    import nbformat
except ImportError:
    os.system('pip install nbformat')
    import nbformat

S3_PREFIX = "https://richardfrancis.info/MyPython/"
OUTPUT_DIR = "jsonld"

def extract_metadata(ipynb_path):
    nb = nbformat.read(ipynb_path, as_version=4)
    filename = Path(ipynb_path).name
    stem = filename.replace(".ipynb", "")
    title = stem
    keywords = ["ipynb", "notebook", "education", "structure", "documentation"]
    description = title  # fallback
   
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
    
    for cell in nb.cells:
        if cell.cell_type == "markdown":
            description = "\n".join(cell.source.splitlines()[1:4]).strip() or title
            break

    modified = datetime.fromtimestamp(os.path.getmtime(ipynb_path)).isoformat()
    return {
        "@context": "https://schema.org",
        "@type": "Dataset",
        "name": title,
        "description": description,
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

def main():
    folder = os.getcwd()
    files = [f for f in os.listdir(folder) if f.endswith('.ipynb')]
    print(f"Found {len(files)} .ipynb files")
    
    os.makedirs(OUTPUT_DIR, exist_ok=True)
    manifests = []
    
    for file in files:
        path = os.path.join(folder, file)
        try:
            metadata = extract_metadata(path)
            with open(os.path.join(OUTPUT_DIR, file.replace(".ipynb", ".json")), "w") as f:
                json.dump(metadata, f, indent=2)
            manifests.append(metadata)
            print(f"Processed: {file}")
        except Exception as e:
            print(f"Error processing {file}: {e}")
   
    with open("MyPython_index.json", "w") as f:
        json.dump({"notebooks": manifests}, f, indent=2)
    
    print(f"Created {len(manifests)} JSON-LD files in {OUTPUT_DIR}/")

if __name__ == "__main__":
    main()