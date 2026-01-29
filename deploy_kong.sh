KONG_ADMIN=http://localhost:8001
CONFIG_FILE=kong.yaml

echo "Applying Kong DB-less config"
curl -i -X POST $KONG_ADMIN/config \
     --header "Content-Type: application/yaml" \
     --data-binary @$CONFIG_FILE

echo "Deployment complete."

# Smoke test list products
echo "Testing list products API"
curl -X POST http://localhost:8000/api/v1/products \
     -H "Content-Type: application/json" \
     -H "Authorization: Bearer <JWT_TOKEN>" \
     -d '{
           "selectInput": {
             "ipcategory": null,
             "ipcode": null,
             "ipminprice": null,
             "ipmaxprice": null
           }
         }'

# Smoke test search products
echo "Testing search products API"
curl -X POST http://localhost:8000/api/v1/products/search \
     -H "Content-Type: application/json" \
     -H "Authorization: Bearer <JWT_TOKEN>" \
     -d '{
           "selectInput": {
             "ipcategory": "electronics",
             "ipcode": null,
             "ipminprice": 100,
             "ipmaxprice": 1000
           }
         }'
