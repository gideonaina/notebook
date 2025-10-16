FROM jupyter/base-notebook:latest

# switch to root so we can mkdir + chown
USER root
RUN apt-get update && apt-get install -y curl make

RUN mkdir -p /home/jovyan/work \
    && chown -R jovyan:users /home/jovyan/work

USER jovyan

WORKDIR /home/jovyan/work
COPY ./requirements.txt .

RUN pip install -r requirements.txt

EXPOSE 8888

CMD ["start-notebook.sh", "--ServerApp.root_dir=/home/jovyan/work"]
