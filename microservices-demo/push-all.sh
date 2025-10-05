#!/bin/bash
USERNAME="manojkumar0143"
SERVICES=("adservice" "cartservice" "checkoutservice" "currencyservice" "emailservice" "frontend" "loadgenerator" "paymentservice" "productcatalogservice" "recommendationservice" "shippingservice" "shoppingassistantservice")

docker login

for service in "${SERVICES[@]}"; do
  echo "🚀 Pushing $service..."
  docker tag microservices-demo-$service:latest $USERNAME/$service:latest
  docker push $USERNAME/$service:latest
done
