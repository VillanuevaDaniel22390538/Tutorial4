# Usar una imagen de Node.js para construir la aplicación
FROM node:18 AS build-stage

# Establecer el directorio de trabajo
WORKDIR /app

# Copiar los archivos de definición de paquetes
COPY package*.json ./

# Instalar las dependencias del proyecto
RUN npm install

# Copiar el resto del código de la aplicación
COPY . .

# Construir la aplicación para producción
RUN npm run build

# Usar una imagen ligera de Nginx para servir la aplicación
FROM nginx:1.19.0-alpine

# Copiar los archivos construidos desde la etapa anterior
COPY --from=build-stage /app/dist /usr/share/nginx/html

# Exponer el puerto 80 para Nginx
EXPOSE 80

# Comando para ejecutar Nginx
CMD ["nginx", "-g", "daemon off;"]