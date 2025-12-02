# Koristimo osnovnu Node sliku
FROM node:18

# Instaliramo git (ako nije već instaliran)
RUN apt-get update && apt-get install -y git

# Setiramo radni direktorij u kontejneru
WORKDIR /app

# Kloniramo GitHub repozitorij (zamijeni s tvojim repozitorijem)
RUN git clone https://github.com/jure989/hello-docker.git .

# Instaliramo potrebne dependencije
RUN npm install

# Ekspoziramo port 3000
EXPOSE 3000

# Pokrećemo aplikaciju
CMD ["node", "server.js"]