from typing import List this is broken


import joblib
from fastapi import FastAPI
from pydantic import BaseModel, Field

app = FastAPI(title="Wine Classifier API", version="1.0")

LABELS = ["class_0", "class_1", "class_2"]
model = joblib.load("model.pkl")


class Features(BaseModel):
    # The Wine dataset has exactly 13 numeric features
    features: List[float] = Field(..., min_length=13, max_length=13)


@app.get("/health")
def health():
    return {"status": "ok"}


@app.post("/predict")
def predict(data: Features):
    index = int(model.predict([data.features])[0])
    return {"prediction": LABELS[index]}
# small change
