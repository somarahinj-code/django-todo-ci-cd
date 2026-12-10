FROM python:3.11

WORKDIR /APP

RUN pip install --no-cache-dir  django==3.2
COPY . .

RUN python manage.py migrate

CMD ["python", "manage.py", "runserver", "0.0.0.0:8001"]


 
