// Ejecuta un contenedor de Docker que utiliza una imagen que ya tiene instalado terraform.
docker run -it --rm --entrypoint /bin/sh -v "${PWD}:/workspace" -w /workspace hashicorp/terraform:latest

docker run -it --rm --entrypoint /bin/sh -v "${PWD}:/workspace" -w /workspace terraform-debian

docker build -t terraform-debian .
