FROM python:3.12-slim

ENV FLYWHEEL="/flywheel/v0"
WORKDIR ${FLYWHEEL}

# install main dependenices
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# copy main files into working directory
COPY run.py manifest.json $FLYWHEEL/
COPY fw_move_session_to_proj ${FLYWHEEL}/fw_move_session_to_proj 
COPY ./ $FLYWHEEL/

# start the pipeline
RUN chmod a+x $FLYWHEEL/run.py
RUN chmod -R 777 .
ENTRYPOINT ["python","/flywheel/v0/run.py"]
