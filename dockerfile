#**********DOCKERFILE***********

FROM python:3.10-slim-bookworm

WORKDIR /FLASK-APP

RUN python3 -m pip install --upgrade pip

COPY requirements.txt requirements.txt

RUN pip3 install -r requirements.txt

COPY . .

CMD ["python", "-m", "flask", "--app", "Loan_app.py","run", "--host=0.0.0.0"]