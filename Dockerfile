# Koristimo osnovnu Node sliku
FROM node:18

# Instaliramo git (ako nije već instaliran)
RUN apt-get update && apt-get install -y git

# Setiramo radni direktorij u kontejneru
WORKDIR /app

# Kopiramo lokalne fajlove u lokalni direktorijum unutar kontenjera 
COPY . .

# Instaliramo potrebne dependencije
RUN npm install

# Ekspoziramo port 3000
EXPOSE 3000

# Pokrećemo aplikaciju
CMD ["node", "server.js"]