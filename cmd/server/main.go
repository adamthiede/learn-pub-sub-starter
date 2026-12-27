package main

import (
	"fmt"
	"os"
	"os/signal"
)
import (
	amqp "github.com/rabbitmq/amqp091-go"
)

func main() {
	fmt.Println("Starting Peril server...")
	cstring := "amqp://guest:guest@localhost:5672/"
	conn, err := amqp.Dial(cstring)
	if err != nil {
		fmt.Printf("Error: %s\n", err)
		os.Exit(0)
	}
	defer conn.Close()
	fmt.Printf("Connected to %s\n", cstring)

	chn, err := conn.Channel()
	if err != nil {
		fmt.Printf("Error: %s\n", err)
		os.Exit(0)
	}
	defer chn.Close()
	fmt.Printf("%s\n", chn)

	// wait for ctrl+c
	signalChan := make(chan os.Signal, 1)
	signal.Notify(signalChan, os.Interrupt)
	<-signalChan
	fmt.Print("Shutting down...\n")
}
