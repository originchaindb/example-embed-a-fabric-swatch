# Embed a fabric swatch

**Fashion design** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3501) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#embed-a-fabric-swatch)

**How does a computer compare fabric pictures?** An image embedder turns pixels into a list of numbers. Similar pictures can land close together, even when the designer never wrote matching descriptions.

Open the three swatches in the project. The local model called Clip reads each image. Python stores its numbers beside the picture code in the vector index.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-embed-a-fabric-swatch.git
cd example-embed-a-fabric-swatch
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | colour | pattern |
| --- | --- | --- |
| Ocean | Blue | Stripes |
| Sky | Blue | Dots |
| Clay | Red | Plain |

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

3. The first load creates `unishop.swatches` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, colour
FROM unishop.swatches
ORDER BY id;
```

Inspect the catalogue keys and colours first. Two swatches share the same colour, so a colour filter cannot pick a pattern.

### 2. Answer the question

```sql
SELECT id, pattern
FROM unishop.swatches
WHERE colour = 'Blue'
ORDER BY id;
```

Show the patterns on those blue cards. Ocean has stripes and Sky has dots. The project searches with the striped picture and prints its closest matches.

```json
[
  {
    "id": "Ocean",
    "pattern": "Stripes"
  },
  {
    "id": "Sky",
    "pattern": "Dots"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.

## Take it further

Replace Ocean with Sky in `python explore.py Ocean`. Each image has 512 coordinates. Compare the nearest neighbour and the next two patterns.

![Ocean](images/Ocean.png) ![Sky](images/Sky.png) ![Clay](images/Clay.png)

The sample images are original synthetic drawings. The script encodes the three bundled pictures and writes a vector per picture to the practice table. Use only a disposable development database.

Install local inference with `python -m pip install -r model-requirements.txt`. On first use, the project downloads pinned public ONNX weights from Hugging Face. Computation runs locally on the CPU without a model API key. The sample database receives the records and, for image search, the derived vectors. Treat generated language as a draft and compare it to the original source. See the [CLIP model](https://huggingface.co/Xenova/clip-vit-base-patch32) and [FLAN-T5 model](https://huggingface.co/Xenova/flan-t5-small) for model details.

After the connected sample run, leave the environment variables set and run `python explore.py`.

## Try a change

Swap the query image. Compare the first result and the runner up. A similarity score is a clue you can inspect.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
