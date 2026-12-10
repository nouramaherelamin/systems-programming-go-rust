// Noura Maher Mohamed - 692400276 - A3

package main

import "fmt"

type Book struct {
    Title     string
    Author    string
    Pages     int
    Available bool
}

func describe(b Book) {
    status := "AVAILABLE"

    if !b.Available {
        status = "ON LOAN"
    }

    length := "short read"

    if b.Pages > 300 {
        length = "long read"
    }

    fmt.Printf("%s by %s (%s, %d pages, %s)\n",
        b.Title, b.Author, status, b.Pages, length)
}

func main() {
    book1 := Book{
        Title: "River Songs",
        Author: "T. Okafor",
        Pages: 210,
        Available: true,
    }

    book2 := Book{
        Title: "The Long Winter",
        Author: "R. Iversen",
        Pages: 412,
        Available: false,
    }

    book3 := Book{
        Title: "Star Maps",
        Author: "L. Chen",
        Pages: 95,
        Available: true,
    }

    describe(book1)
    describe(book2)
    describe(book3)
}
