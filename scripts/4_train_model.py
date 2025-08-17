import os
import pandas as pd
from sklearn.ensemble import RandomForestClassifier
from sklearn.model_selection import train_test_split
from sklearn.metrics import classification_report, accuracy_score
import joblib
import matplotlib.pyplot as plt

# Load features and labels
SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))
FEATURE = os.path.join(SCRIPT_DIR, "..", "data", "features.csv")
MODEL = os.path.join(SCRIPT_DIR, "..", "data", "model.pkl")
df = pd.read_csv(FEATURE)
X = df.drop("label", axis=1)
y = df["label"]

# Split into train/test
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42
)

# Train RandomForest
clf = RandomForestClassifier(n_estimators=100, random_state=42)
clf.fit(X_train, y_train)

# Evaluate
y_pred = clf.predict(X_test)
print("Accuracy:", accuracy_score(y_test, y_pred))
print(classification_report(y_test, y_pred))

# Save model
joblib.dump(clf, MODEL)
print("✅ Model saved to data/model.pkl")

# Plot feature importances
importances = clf.feature_importances_
feature_names = X.columns
plt.figure(figsize=(10, 6))
plt.barh(feature_names, importances)
plt.xlabel("Importance")
plt.title("Feature Importances")
plt.tight_layout()
plt.show()