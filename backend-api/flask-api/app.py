import os
from flask import Flask, jsonify
from dotenv import load_dotenv

load_dotenv()

app = Flask(__name__)

@app.route('/health', methods=['GET'])
def health():
    return jsonify({
        "status": "healthy",
        "compute": "Azure Function / VM Flask Service"
    }), 200

@app.route('/api/items', methods=['GET'])
def get_items():
    return jsonify([
        {"id": 1, "name": "Enterprise Item A", "source": "CosmosDB (Simulated)"},
        {"id": 2, "name": "Enterprise Item B", "source": "CosmosDB (Simulated)"}
    ]), 200

if __name__ == '__main__':
    port = int(os.environ.get('PORT', 80))
    app.run(host='0.0.0.0', port=port)
