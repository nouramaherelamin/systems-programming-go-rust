// Noura Maher Mohamed - 692400276 - A3

package main

import "fmt"

func main() {
    planet := "Mars"
    distance := 228
    moons := 2
    hasRings := false

    fmt.Println("Planet report")
    fmt.Println(planet, "is", distance, "million km from the Sun")
    fmt.Printf("Moons: %d\n", moons)
    fmt.Printf("Rings: %t\n", hasRings)
}
