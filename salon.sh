#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=salon --tuples-only --no-align -c"


LIST_SERVICES() {
  echo "What service would you like?"
  SERVICES=$($PSQL "SELECT service_id, name FROM services ORDER BY service_id")

  while IFS='|' read -r SERVICE_ID SERVICE_NAME; do
    if [[ -n "$SERVICE_ID" ]]; then
      echo "$SERVICE_ID) $SERVICE_NAME"
    fi
  done <<< "$SERVICES"
}

LIST_SERVICES

SERVICE_NAME=""
while [[ -z "$SERVICE_NAME" ]]; do
  read SERVICE_ID_SELECTED

  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id = $SERVICE_ID_SELECTED")

  if [[ -z "$SERVICE_NAME" ]]; then
    LIST_SERVICES
  fi
done


echo "What's your phone number?"
read CUSTOMER_PHONE

CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")

if [[ -z "$CUSTOMER_ID" ]]; then

  echo "What's your name?"
  read CUSTOMER_NAME


  INSERT_CUSTOMER=$($PSQL "INSERT INTO customers (name, phone) VALUES ('$CUSTOMER_NAME', '$CUSTOMER_PHONE')")


  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
else

  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE customer_id = $CUSTOMER_ID")
fi


echo "What time would you like your $SERVICE_NAME, $CUSTOMER_NAME?"
read SERVICE_TIME


INSERT_APPOINTMENT=$($PSQL "INSERT INTO appointments (customer_id, service_id, time) VALUES ($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")


echo "I have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."