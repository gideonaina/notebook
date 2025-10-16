PROFILE:=dev

.PHONY: 


start:
	docker compose --profile ${PROFILE} up --build

stop:
	docker compose --profile ${PROFILE} down -v