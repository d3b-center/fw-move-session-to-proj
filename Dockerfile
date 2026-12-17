FROM python:3.12-slim

ENV FLYWHEEL="/flywheel/v0"
WORKDIR ${FLYWHEEL}

# install main dependenices
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# copy main files into working directory
COPY ./ $FLYWHEEL/

# start the pipeline
RUN chmod a+x $FLYWHEEL/run.py
RUN chmod -R 777 .
ENTRYPOINT ["python","/flywheel/v0/run.py"]
