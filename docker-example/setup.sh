#!/bin/bash

set -e

cd "$(dirname "$0")"

if [ -f .env ]; then
    echo "El archivo .env ya existe."
    exit 0
fi

JWT_SECRET=$(openssl rand -base64 64 | tr -d '\n')

sed "s|REPLACE_WITH_BASE64_SECRET|$JWT_SECRET|" \
    .env.example > .env

chmod 600 .env

echo "Archivo .env generado correctamente."
echo "JWT_SECRET generado automáticamente."