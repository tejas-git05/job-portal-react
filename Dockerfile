# ---------- Production Stage ----------
FROM nginx:alpine

# Copy already-built dist from Jenkins workspace
COPY dist /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]