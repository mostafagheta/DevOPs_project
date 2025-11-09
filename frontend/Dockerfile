FROM nginx:latest

RUN rm -rf /usr/share/nginx/html/*

ARG LOCAL_IP
ENV LOCAL_IP=${LOCAL_IP}

COPY . /usr/share/nginx/html
COPY ./nginx.conf /etc/nginx/conf.d/default.conf

RUN find /usr/share/nginx/html -type f -name "*.html" -exec \
    sed -i "s|LOCAL_IP_PLACEHOLDER|${LOCAL_IP}|g" {} \;


EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]