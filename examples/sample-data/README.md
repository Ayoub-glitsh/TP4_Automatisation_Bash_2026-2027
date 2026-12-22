# Sample Data

This directory is reserved for additional sample data files used during testing
and demonstration.

## Available files

| File | Location | Used by |
|------|----------|---------|
| `ventes_mars.csv` | `examples/` | Exercise 2 (`controle_fichier.sh`) |

## CSV format

The CSV files in this project use a semicolon (`;`) as the field separator:

```
ID;Client;Montant;Statut
F01;Atlas_SARL;12000;Paye
F02;Beni_Mellal_Tech;4500;Impaye
```

## Creating your own test files

```bash
# Non-empty CSV
echo "ID;Client;Montant;Statut" > my_test.csv
echo "F01;MyClient;5000;Paye"  >> my_test.csv

# Empty CSV
touch empty_test.csv
```
