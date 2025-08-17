import os
import pandas as pd
import joblib

# Load the trained model
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
FEATURES_CSV = os.path.join(SCRIPT_DIR, "..", "data", "features_testing.csv")
MODEL_PATH = os.path.join(SCRIPT_DIR, "..", "data", "model.pkl")
# MODEL_PATH = "../data/model.pkl"
# FEATURES_CSV = "../data/features_testing.csv"

model = joblib.load(MODEL_PATH)
print("[OK]  Model loaded successfully.")

# Load features for the test programs
features = pd.read_csv(FEATURES_CSV)
X_test = features.drop("file", axis=1, errors="ignore")  # Drop non-feature columns

# Predict optimizations
predictions = model.predict(X_test)

# Display predictions
for file, pred in zip(features["file"], predictions):
    print(f"File: {file}, Predicted Optimization: {pred}")
    