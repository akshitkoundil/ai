FROM ollama/ollama

RUN apt update && apt install -y python3 python3-pip git curl

RUN pip3 install open-webui

ENV OLLAMA_HOST=0.0.0.0
ENV WEBUI_HOST=0.0.0.0
ENV WEBUI_PORT=8080

EXPOSE 11434 8080

CMD ollama serve & open-webui serve --host 0.0.0.0 --port 8080
