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
    INPUT_NUMBER=$1
  elif [[ $1 =~ ^[A-Z][a-z]?$ ]]
  then
    INPUT_SYMBOL=$1
  elif [[ $1 =~ ^[A-Z][a-z]{2,}$ ]]
  then
    INPUT_NAME=$1
  else
    echo "Please input valid atomic number, symbol, or name."
  fi
fi