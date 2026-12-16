from originchain import Client
from run import QUESTIONS

with Client.from_env() as db:
    first, facts = [db.sql.run(q).rows for q in QUESTIONS]
print("Conflicting terms. Ask for review." if facts and facts[0]["versions"]>1 else "Check the source", first)
