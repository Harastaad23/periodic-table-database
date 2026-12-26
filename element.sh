#!/bin/bash
# Accept argument in the form of an atomic number, symbol, or name then give output some information about it
PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only -c"

if [[ -z $* ]]
then
  echo "Please provide an element as an argument."
elif [[ $# -gt 1 ]]
then
  echo "Please provide only one input."
else
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    CHECK=$($PSQL "SELECT EXISTS (SELECT 1 FROM elements WHERE atomic_number = $1) AS value_exists")
  elif [[ $1 =~ ^[A-Z][a-z]?$ ]]
  then
    CHECK=$($PSQL "SELECT EXISTS (SELECT 1 FROM elements WHERE symbol = '$1') AS value_exists")
  elif [[ $1 =~ ^[A-Z][a-z]{2,}$ ]]
  then
    CHECK=$($PSQL "SELECT EXISTS (SELECT 1 FROM elements WHERE name = '$1') AS value_exists")
  else
    echo "Please input valid atomic number, symbol, or name."
  fi

  CHECK=$(echo "$CHECK" | sed -E 's/^ *| *$//g')

  if [[ $CHECK == "t" ]]
  then
    echo "True"
  else
    echo "I could not find that element in the database."
  fi
fi