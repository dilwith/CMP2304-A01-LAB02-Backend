# Estágio 1: Imagem base para desenvolvimento
FROM node:lts-alpine

# Define o diretório de trabalho dentro do contêiner
WORKDIR /usr/src/app

# Copia os arquivos de dependência
COPY package*.json ./

# Instala as dependências
RUN npm install

# Copia o restante do código da aplicação
COPY . .

# Expõe a porta padrão do NestJS
EXPOSE 3000

# Comando para iniciar o servidor de desenvolvimento do NestJS (com hot-reload)
CMD ["npm", "run", "start:dev"]