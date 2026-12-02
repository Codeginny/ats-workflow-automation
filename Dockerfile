# Imagen para publicar la demo (Coolify u otro servidor con Docker). Funciona en ARM y x86.
# Muestra las 9 postulaciones ficticias de Carolina Méndez. Sin asistente ni SMTP: no prepara ofertas nuevas ni envía mails.
FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
ENV PORT=8765 CLAVE_PANEL=123456
EXPOSE 8765
CMD ["python", "plataforma/servidor.py"]
