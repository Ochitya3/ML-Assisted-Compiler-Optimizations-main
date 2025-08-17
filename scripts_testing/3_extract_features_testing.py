import os
import pandas as pd

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
OUTPUT_CSV = os.path.join(SCRIPT_DIR, "..", "data", "features_testing.csv")
IR_DIR = os.path.join(SCRIPT_DIR, "..", "ir_testing")
# IR_DIR = "../ir_testing"  # Folder containing test IR files
# OUTPUT_CSV = "../data/features_testing.csv"  # Output CSV for test features

def extract_features_from_ir(ir_file):
    # Dummy feature extraction logic (replace with your actual logic)
    features = {
        "add": 0,
        "sub": 0,
        "mul": 0,
        "div": 0,
        "load": 0,
        "store": 0,
        "call": 0,
        "icmp": 0,
        "br": 0,
        "phi": 0,
        "ret": 0,
    }
    with open(ir_file, "r") as f:
        for line in f:
            for key in features.keys():
                if key in line:
                    features[key] += 1
    return features

os.makedirs(os.path.dirname(OUTPUT_CSV), exist_ok=True)

data = []
for fname in os.listdir(IR_DIR):
    if fname.endswith('.ll'):
        ir_path = os.path.join(IR_DIR, fname)
        features = extract_features_from_ir(ir_path)
        features["file"] = fname
        data.append(features)

df = pd.DataFrame(data)
df.to_csv(OUTPUT_CSV, index=False)
print(f"[OK] Features extracted and saved to {OUTPUT_CSV}")