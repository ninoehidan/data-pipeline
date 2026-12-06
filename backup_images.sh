#!/bin/bash

# Define os caminhos
BACKUP_DIR="/home/baptista/projetos"
DATE=$(date +%F)

echo "--- Iniciando Backup do Ambiente ---"

# 1. Backup das Imagens Docker (Estado atual das libs e correções)
echo "Salvando imagem do Airflow em .tar..."
docker save lib-airflow-custom:latest > $BACKUP_DIR/lib-airflow-custom-backup.tar

echo "Salvando imagem do Kafka Connect em .tar..."
docker save lib-kafka-connect-custom:latest > $BACKUP_DIR/lib-kafka-connect-custom-backup.tar

# 2. Backup do Banco de Dados (Opcional, mas recomendado)
# Como agora o banco é físico, vamos criar um ZIP da pasta de dados
echo "Criando snapshot compactado da pasta de dados do Postgres..."
sudo tar -cpf $BACKUP_DIR/postgres_data_snapshot_$DATE.tar /home/baptista/projetos/data-pipeline/postgres_data

echo "--- Backup concluído com sucesso em $BACKUP_DIR ---"
ls -lh $BACKUP_DIR/*.tar
