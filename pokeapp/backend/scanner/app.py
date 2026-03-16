
from flask import Flask,request,jsonify
from ultralytics import YOLO

app = Flask(__name__)
model = YOLO("pokemon_card_detector.pt")  # placeholder model

@app.route("/scan",methods=["POST"])
def scan():
    file = request.files["image"]
    results = model(file)
    cards = []
    for r in results:
        for box in r.boxes:
            cards.append(box.xyxy.tolist())
    return jsonify(cards)

app.run(port=5001)
