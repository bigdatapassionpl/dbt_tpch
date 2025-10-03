
# DBT Workshop

### Creation of virtual environment
~~~bash
python3.11 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
dbt --version
~~~

### Delete virtual environment
~~~bash
deactivate
rm -rf .venv
rm -rf logs
rm -rf target
~~~
