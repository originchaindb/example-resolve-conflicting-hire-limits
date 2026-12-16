# Resolve conflicting hire limits

**Instrument hire** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3604) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#resolve-conflicting-hire-limits)

**How long can I keep this violin?** A rental assistant has two different answers for the same question. Passing both to a model without checking can turn a conflict into a confident guess.

Hold up two slips. One promises five days, another eight. Neither has an edition date to settle the disagreement.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-resolve-conflicting-hire-limits.git
cd example-resolve-conflicting-hire-limits
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | topic | days |
| --- | --- | --- |
| A | violin | 5 |
| B | violin | 8 |
| C | cello | 7 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.hireterms` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, days
FROM unishop.hireterms
WHERE topic = 'violin'
ORDER BY id;
```

Read both violin rules and their labels. The cello policy belongs to a different instrument.

### 2. Answer the question

```sql
SELECT COUNT(DISTINCT days) AS versions
FROM unishop.hireterms
WHERE topic = 'violin';
```

Count distinct answers for violin. Two different values tell the Python project to pause and request a review.

```json
[
  {
    "versions": 2
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.

## Take it further

Inspect how this project handles evidence before presenting an answer. The demonstration uses only the records in your practice table.

After the connected sample run, leave the environment variables set and run `python explore.py`.

## Try a change

Make both limits agree. Two copies of the same fact are different from two conflicting facts.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
