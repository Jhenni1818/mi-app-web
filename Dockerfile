# 1. Usamos una imagen base oficial de Python
FROM python:3.9-slim

# 2. Establecemos el directorio de trabajo dentro del contenedor
WORKDIR /app

# 3. Copiamos el archivo de dependencias y las instalamos
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. Copiamos el resto de nuestra aplicación
COPY app.py .

# 5. Le decimos a Docker que nuestra app usa el puerto 5000
EXPOSE 5000

# 6. Comando para arrancar la aplicación
CMD ["python", "app.py"]