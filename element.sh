#!/bin/bash
# Accept argument in the form of an atomic number, symbol, or name then give output some information about it
PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only --no-align -c"

if [[ -z $* ]]
then
  echo "Please provide an element as an argument."
elif [[ $# -gt 1 ]]
then
  echo "Please provide only one input."
else
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    INPUT_NUM=$1
    CHECK=$($PSQL "SELECT EXISTS (SELECT 1 FROM elements WHERE atomic_number = $1) AS value_exists")
  elif [[ $1 =~ ^[A-Z][a-z]?$ ]]
  then
    INPUT_SYMBOL=$1
    CHECK=$($PSQL "SELECT EXISTS (SELECT 1 FROM elements WHERE symbol = '$1') AS value_exists")
  elif [[ $1 =~ ^[A-Z][a-z]{2,}$ ]]
  then
    INPUT_NAME=$1
    CHECK=$($PSQL "SELECT EXISTS (SELECT 1 FROM elements WHERE name = '$1') AS value_exists")
  else
    echo "Please input valid atomic number, symbol, or name."
  fi

  CHECK=$(echo "$CHECK" | sed -E 's/^ *| *$//g')

  if [[ $CHECK == "t" ]]
  then
    if [[ $INPUT_NUM ]]
    then
      ELEMENT_INFO=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius\
      FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id)\
      WHERE atomic_number = $INPUT_NUM")
    elif [[ $INPUT_SYMBOL ]]
    then
      ELEMENT_INFO=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius\
      FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id)\
      WHERE symbol = '$INPUT_SYMBOL'")
    else
      ELEMENT_INFO=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius\
      FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id)\
      WHERE name = '$INPUT_NAME'")
    fi
    IFS='|' read -r NUM NAME SYMBOL TYPE MASS MELTING BOILING <<< "$ELEMENT_INFO"
    echo "The element with atomic number $NUM is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. Hydrogen has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
  else
    echo "I could not find that element in the database."
  fi
fi