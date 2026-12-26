# Periodic Table Database

A command-line application that retrieves chemical element information from a PostgreSQL relational database using Bash.

This project was developed as part of the freeCodeCamp Relational Database certification.

## Features

- Search for elements by atomic number, chemical symbol, or element name.
- Retrieve atomic mass, element type, melting point, and boiling point.
- Validate command-line arguments using regular expressions.
- Handle missing arguments and nonexistent elements.

## Technologies Used

- PostgreSQL
- SQL
- Bash
- Git
- Linux

## Database Structure

The database consists of three related tables:

- `elements` — stores atomic numbers, symbols, and element names.
- `properties` — stores physical and chemical properties.
- `types` — stores element classifications.

The tables are connected using primary and foreign keys to maintain relational integrity and reduce data redundancy.

## Installation

### Prerequisites

- PostgreSQL
- Bash
- Git

### Setup

Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/periodic-table-database.git
cd periodic-table-database
```

Restore the database:

```bash
psql -U postgres -d postgres -f periodic_table.sql
```

Update the PostgreSQL username in `element.sh` to match your local database configuration.

Make the script executable:

```bash
chmod +x element.sh
```

## Usage

Search by atomic number:

```bash
./element.sh 1
```

Search by chemical symbol:

```bash
./element.sh H
```

Search by element name:

```bash
./element.sh Hydrogen
```

Example output:

```text
The element with atomic number 1 is Hydrogen (H). It's a nonmetal, with a mass of 1.008 amu. Hydrogen has a melting point of -259.1 celsius and a boiling point of -252.9 celsius.
```

## Skills Demonstrated

- Relational database design
- Database normalization
- Primary and foreign key constraints
- SQL joins and data retrieval
- Bash scripting
- Regular expressions
- Command-line argument validation
- Error handling
- Git version control and branching
- Conventional Commits

## Project Status

Completed — all freeCodeCamp automated project tests passed.

## Acknowledgments

This project was completed as part of the [freeCodeCamp Relational Database Certification](https://www.freecodecamp.org/learn/relational-database/).