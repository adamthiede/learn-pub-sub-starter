#!/bin/bash

c="$(command -v docker || command -v podman)"
img="rabbitmq-stomp" #"rabbitmq:3.13-management"

start_or_run () {
    $c inspect peril_rabbitmq > /dev/null 2>&1

    if [ $? -eq 0 ]; then
        echo "Starting Peril RabbitMQ container..."
        $c start peril_rabbitmq
    else
        echo "Peril RabbitMQ container not found, creating a new one..."
        $c run -d --name peril_rabbitmq -p 61613:61613 -p 5672:5672 -p 15672:15672 $img
    fi
}

case "$1" in
    start)
        start_or_run
        ;;
    stop)
        echo "Stopping Peril RabbitMQ container..."
        $c stop peril_rabbitmq
        ;;
    logs)
        echo "Fetching logs for Peril RabbitMQ container..."
        $c logs -f peril_rabbitmq
        ;;
    *)
        echo "Usage: $0 {start|stop|logs}"
        exit 1
esac
