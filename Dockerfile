FROM python:3.11-slim

WORKDIR /app

RUN groupadd --gid 1000 app \
    && useradd --uid 1000 --gid 1000 --create-home app

COPY requirements.txt requirements.txt

RUN pip install -r requirements.txt
RUN pip install jupyter

RUN pip install jupyterlab-llm-assistant
RUN jupyter server extension enable jupyterlab_llm_assistant --sys-prefix

USER app
