#!/bin/bash
# Accept argument in the form of an atomic number, symbol, or name then give output some information about it
PSQL="psql -X --username=${DB_USER:-freecodecamp} --dbname=periodic_table --tuples-only --no-align -c"

# if user didn't provide argument
if [[ -z $* ]]
then
  echo "Please provide an element as an argument."
# if user provide more than one argument
elif [[ $# -gt 1 ]]
then
  echo "Please provide only one input."
# if user provide one argument
else
  # if user input atomic number
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    INPUT_NUM=$1
    # check if atomic number exist in database
    CHECK=$($PSQL "SELECT EXISTS (SELECT 1 FROM elements WHERE atomic_number = $1) AS value_exists")
  # if user input atomic symbol
  elif [[ $1 =~ ^[A-Z][a-z]?$ ]]
  then
    INPUT_SYMBOL=$1
    # check if atomic symbol exist in database
    CHECK=$($PSQL "SELECT EXISTS (SELECT 1 FROM elements WHERE symbol = '$1') AS value_exists")
  # if user input atom name
  elif [[ $1 =~ ^[A-Z][a-z]{2,}$ ]]
  then
    INPUT_NAME=$1
    # check if atom name exist in database
    CHECK=$($PSQL "SELECT EXISTS (SELECT 1 FROM elements WHERE name = '$1') AS value_exists")
  # if user provide invalid argument
  else
    echo "I could not find that element in the database."
    exit 0
  fi

  # remove whitespace from ' t' to 't'
  CHECK=$(echo "$CHECK" | sed -E 's/^ *| *$//g')

  # if input is in the database
  if [[ $CHECK == "t" ]]
  then
    # if input is atomic number
    if [[ $INPUT_NUM ]]
    then
      # collect needed info from database
      ELEMENT_INFO=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius\
      FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id)\
      WHERE atomic_number = $INPUT_NUM")
    # if input is atomic symbol
    elif [[ $INPUT_SYMBOL ]]
    then
      # collect needed info from database
      ELEMENT_INFO=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius\
      FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id)\
      WHERE symbol = '$INPUT_SYMBOL'")
    # if input is atom name
    else
      # collect needed info from database
      ELEMENT_INFO=$($PSQL "SELECT atomic_number, name, symbol, type, atomic_mass, melting_point_celsius, boiling_point_celsius\
      FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id)\
      WHERE name = '$INPUT_NAME'")
    fi
    # info separator
    IFS='|' read -r NUM NAME SYMBOL TYPE MASS MELTING BOILING <<< "$ELEMENT_INFO"
    # print final output
    echo "The element with atomic number $NUM is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
  # if input not found in database
  else
    echo "I could not find that element in the database."
  fi
fi