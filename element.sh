#!/bin/bash
PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only -c"
if [[ -z $1 ]]
then
  echo Please provide an element as an argument.
else 
  
  
  
  if [[ $1 =~ [0-9]+  ]]
  then
    NUMBER=$($PSQL "SELECT atomic_number FROM properties WHERE atomic_number = $1")
    #echo $NUMBER
  else
    if [[  $1 =~ ^[A-Z]$ || $1 =~ ^[A-Z][a-z]$ ]]
    then
      SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE symbol ='$1'")
      #echo $SYMBOL
    else 
      NAME=$($PSQL "SELECT name FROM elements WHERE name = '$1'")
      #echo $NAME
    fi
  fi
  if [[ -z $NAME && -z $NUMBER && -z $SYMBOL ]]
  then 
    echo I could not find that element in the database.
  else
    #echo "$($PSQL "SELECT * FROM elements INNER JOIN properties USING(atomic_number)")"
    echo "$($PSQL "SELECT * FROM elements INNER JOIN properties USING(atomic_number)")"| while read ANUMBER BAR SYMBOL BAR ANAME BAR AMASS BAR MP BAR BP BAR TID
  do
    TYPE=$($PSQL "SELECT type FROM types WHERE type_id = $TID")
    if [[ $ANUMBER = $1 || $ANAME = $1 || $SYMBOL = $1 ]]
    then
      echo "The element with atomic number $ANUMBER is $ANAME ($SYMBOL). It's a$TYPE, with a mass of $AMASS amu. $ANAME has a melting point of $MP celsius and a boiling point of $BP celsius." 
    fi
  done
  fi
  
fi