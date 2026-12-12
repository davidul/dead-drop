FROM python:3.12-alpine

COPY requirements.txt /requirements.txt
COPY dd-app /dd-app
COPY instance /instance
COPY run.sh /run.sh

RUN chmod +x /run.sh \
    && pip install --no-cache-dir -r /requirements.txt

WORKDIR /

CMD ["./run.sh"]
