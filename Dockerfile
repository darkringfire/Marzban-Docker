ARG PYTHON_VERSION=3.12

FROM python:$PYTHON_VERSION-slim

RUN apt-get update \
&& apt-get install -y --no-install-recommends build-essential git curl unzip gcc python3-dev libpq-dev \
&& rm -rf /var/lib/apt/lists/* \
&& curl -L https://github.com/Gozargah/Marzban-scripts/raw/master/install_latest_xray.sh | bash \
&& git clone https://github.com/darkringfire/Marzban.git /code

RUN python3 -m pip install --upgrade pip "setuptools<82" \
    && pip install --no-cache-dir --upgrade -r /code/requirements.txt

WORKDIR /code

RUN ln -s /code/marzban-cli.py /usr/bin/marzban-cli \
    && chmod +x /usr/bin/marzban-cli \
    && marzban-cli completion install --shell bash

CMD ["bash", "-c", "alembic upgrade head; python main.py"]
