FROM jupyter/minimal-notebook:python-3.11

USER root
RUN apt-get update && apt-get install -y libpq-dev gcc && rm -rf /var/lib/apt/lists/*

COPY pyproject.toml ./
RUN pip install --upgrade pip && pip install .

WORKDIR /home/jovyan/notebooks

EXPOSE 8888
