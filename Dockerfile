FROM apache/airflow:2.7.1

USER root

# 1. Instalação de dependências de sistema:
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    procps \
    default-jre \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Configura o JAVA_HOME
ENV JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64

USER airflow

# 2. Instalação das bibliotecas Python
# Adicionamos a trava do openlineage e dos providers para serem compatíveis com o Airflow 2.7.1
RUN pip install --no-cache-dir \
    "apache-airflow-providers-openlineage==1.1.0" \
    "apache-airflow-providers-apache-spark==4.1.1" \
    "apache-airflow-providers-amazon==8.2.0" \
    pyspark==3.4.1 \
    duckdb \
    confluent-kafka \
    pandas \
    pyarrow \
    requests \
    pika \
    dbt-core \
    dbt-postgres \
    dbt-duckdb
