from flask import Flask
app = Flask(__name__)

@app.route('/')
def hello_world():
    return '¡Página web de muestra funcionando correctamente!'

if __name__ == '__main__':
    # La app corre internamente en el 8080
    app.run(host='0.0.0.0', port=8080)
