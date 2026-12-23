# Runtime image only. GitHub Actions runs `flutter build web` and then builds
# this file, so the final image is nginx serving mobile/build/web.
# The VPS pulls the published image and never compiles Flutter.
FROM nginx:1.27-alpine

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY build/web/ /usr/share/nginx/html/

EXPOSE 80
