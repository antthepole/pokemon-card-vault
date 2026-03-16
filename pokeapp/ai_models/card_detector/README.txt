
Pretrained Model Placeholder

Replace 'pokemon_card_detector.pt' with a trained YOLOv8 model.
Training dataset suggestion:
- Pokémon TCG card images dataset (~23k images)
- Augment rotations and lighting

Training command example:
yolo detect train data=dataset.yaml model=yolov8n.pt epochs=50
