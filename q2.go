// Noura Maher Mohamed - 692400276 - A3

package main

import "fmt"

func ticketPrice(age int, luggageKg int) int {
    fare := 0

    if age < 6 {
        fare = 0
    } else if age < 18 {
        fare = 20
    } else if age < 65 {
        fare = 40
    } else {
        fare = 24
    }

    if luggageKg > 20 {
        fare += 15
    }

    return fare
}

func main() {
    lina := ticketPrice(4, 8)
    omar := ticketPrice(14, 22)
    priya := ticketPrice(41, 18)
    mateo := ticketPrice(70, 21)

    fmt.Println("Lina pays", lina)
    fmt.Println("Omar pays", omar)
    fmt.Println("Priya pays", priya)
    fmt.Println("Mateo pays", mateo)

    total := lina + omar + priya + mateo
    fmt.Println("Total collected:", total)
}
