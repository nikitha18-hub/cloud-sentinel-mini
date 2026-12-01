# CloudSentinel Mini

CloudSentinel Mini is an educational cloud security configuration scanner. It evaluates five boolean settings against simulated data only; it does not connect to AWS or inspect real infrastructure.

## Run locally

1. Install Python 3.9 or newer.
2. Install dependencies with `pip install -r requirements.txt`.
3. Start the app with `python app.py`.
4. Open `http://127.0.0.1:5000` in your browser.

## API

- `GET /api/sample` returns the simulated example configuration.
- `POST /api/scan` accepts a JSON object containing any of the five boolean settings and returns the score, counts, and five check results. Omitted settings are marked `NOT CHECKED`; each costs 20 demo-score points so unknown settings are not treated as secure. Supplied values must be booleans, and unknown keys are rejected.
- `POST /api/report` accepts `{"results": [...]}`, saves a CSV under `reports/`, and downloads it.

The recognized configuration keys are `public_storage_access`, `encryption_enabled`, `logging_enabled`, `unrestricted_ssh`, and `excessive_iam_admin`.

The demo score starts at 100, subtracts 20 points for each high-risk or unchecked result and 10 points for each medium-risk result, and is clamped between 0 and 100. It is an educational indicator, not an official security rating.

## Run tests

Run `python -m unittest discover -s tests`.

The scanner is a learning demo, not a substitute for reviewing or securing actual cloud infrastructure.
