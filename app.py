from flask import Flask

app = Flask(__name__)

@app.route('/')
def hola_mundo():
    return '<h1>🌟 Hola, soy Jhennifer</h1><p>Esta app está en producción gracias a Docker, GitHub Actions y Render 🚀</p>'

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)