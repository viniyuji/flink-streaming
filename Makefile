up:
	docker compose up -d --build

down:
	docker compose down -v

listen-output:
	docker exec -i kafka /opt/kafka/bin/kafka-console-consumer.sh \
		--bootstrap-server localhost:29092 \
		--topic sales_enriched \
		--from-beginning | grep --line-buffered -v '^null$$' | jq --unbuffered .

generate-data:
	uv run generate_data.py