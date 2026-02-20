# JSON User Analytics

## Objective

Read the JSON file at `/app/input.txt`, filter invalid transactions, aggregate analytics per user, and write the result to `/app/output.txt`.

## Input Format

The file `/app/input.txt` contains a JSON array of transaction objects. Each object has:

```json
{
  "user": "<string>",
  "amount": "<integer>",
  "category": "<string>",
  "status": "<string>"
}
```

## Processing Rules

1. **Filter invalid transactions** — ignore any transaction where:
   - `amount` is less than or equal to `0`
   - `status` is not `"completed"`

2. **Aggregate per user** — for each user, compute:
   - `total_amount`: sum of valid transaction amounts
   - `transaction_count`: number of valid transactions
   - `categories`: list of unique categories from valid transactions, sorted alphabetically

3. **Output format** — write a JSON object to `/app/output.txt`:

```json
{
  "alice": {
    "total_amount": 120,
    "transaction_count": 2,
    "categories": ["food", "travel"]
  },
  "bob": {
    "total_amount": 30,
    "transaction_count": 1,
    "categories": ["travel"]
  }
}
```

## Constraints

- Users must be sorted alphabetically (as JSON object keys).
- `categories` lists must be sorted alphabetically.
- Use absolute paths only: `/app/input.txt` and `/app/output.txt`.
- Overwrite `/app/output.txt` if it already exists.
- Do not hardcode any values; your solution must work dynamically for any valid input.
- Use only standard libraries available in the environment.

## Expected Test Outputs

### Oracle (1.0)

When a correct solution processes the provided input, `/app/output.txt` should contain:

```json
{
  "alice": {
    "total_amount": 120,
    "transaction_count": 2,
    "categories": ["food", "travel"]
  },
  "bob": {
    "total_amount": 30,
    "transaction_count": 1,
    "categories": ["travel"]
  },
  "charlie": {
    "total_amount": 40,
    "transaction_count": 1,
    "categories": ["food"]
  }
}
```

All pytest tests pass and the verifier writes a reward of **1.0** to `/logs/verifier/reward.txt`.

### NOP (0.0)

When no solution is executed (the agent takes no action), `/app/output.txt` is never created. All pytest tests fail and the verifier reward remains **0.0** in `/logs/verifier/reward.txt`.
