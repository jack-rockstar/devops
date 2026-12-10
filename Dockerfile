FROM node:20-alpine

# App directory
WORKDIR /usr/src/app

# demo user ya existe usuario
# ARG USER_ID=1000
# ARG GROUP_ID=1000

# RUN addgroup -g ${GROUP_ID} demo && \
#   adduser -D -u ${USER_ID} -G demo -s /bin/sh demo

# Copiar archivos asignando la propiedad al usuario node existente
COPY --chown=node:node . .

# Instalar dependencias (solo producción) y limpiar cache
RUN npm install --omit=dev && \
  npm cache clean --force

# Cambiar al usuario demo
USER node

# Exponer puerto
EXPOSE 3000

# Comando de inicio
CMD ["node", "./api-test/index.js"]