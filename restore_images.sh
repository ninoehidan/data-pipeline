#!/bin/bash
# Script para restaurar as imagens pesadas do projeto
echo "Restaurando imagem do Airflow..."
docker build -t lib-airflow-custom:latest -f Dockerfile .
echo "Restaurando imagem do Kafka Connect..."
docker build -t lib-kafka-connect-custom:latest -f Dockerfile.connect .
