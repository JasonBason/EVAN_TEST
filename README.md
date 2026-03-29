# Random Number Generator

A simple random number generator available in both Python and R.

## Features

- Generate random integers or floating-point numbers
- Specify custom min/max range
- Generate multiple numbers at once

## Usage

### Python

```bash
python random_number_generator.py [options]
```

### R

```bash
Rscript random_number_generator.R [options]
```

### Options

| Option | Description | Default |
|--------|-------------|---------|
| `--min` | Minimum value | 1 |
| `--max` | Maximum value | 100 |
| `--count` | Number of values to generate | 1 |
| `--float` | Generate floating-point numbers | off |

## Examples

```bash
# Generate a single random number (1-100)
python random_number_generator.py

# Generate 5 numbers between 1-20
python random_number_generator.py --count 5 --min 1 --max 20

# Generate a random float between 0-1
Rscript random_number_generator.R --float --min 0 --max 1
```
