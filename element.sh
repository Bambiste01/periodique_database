#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then 
  echo -e "Please provide an element as an argument."
else 
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    DATA=$($PSQL "SELECT atomic_number,symbol,name,properties.atomic_mass,properties.melting_point_celsius,properties.boiling_point_celsius,types.type FROM elements JOIN properties USING (atomic_number) JOIN types USING(type_id) WHERE atomic_number='$1'")
  else
    DATA=$($PSQL "SELECT atomic_number,symbol,name,properties.atomic_mass,properties.melting_point_celsius,properties.boiling_point_celsius,types.type FROM elements JOIN properties USING (atomic_number) JOIN types USING(type_id) WHERE symbol='$1' OR name='$1'")
  fi
  if [[ -z $DATA ]]
  then
    echo -e "I could not find that element in the database."
  else
    echo $DATA | while IFS="|" read ATOMIC_NUMBER SYMBOL NAME MASS MELTING_POINT BOILING_POINT TYPE 
    do
      echo -e "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
    done
  fi
  
fi

