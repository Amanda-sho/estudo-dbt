FROM python:3.12-slim

WORKDIR /usr/app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . /usr/app

ENV DBT_PROFILES_DIR=/usr/app

#CMD ["dbt", "run"]
