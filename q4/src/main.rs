// Noura Maher Mohamed - 692400276 - A3

fn main() {
    let celsius: f64 = 37.0;

    let fahrenheit = celsius * 9.0 / 5.0 + 32.0;

    println!("{:.0} C is {:.1} F", celsius, fahrenheit);

    let label = if celsius >= 30.0 {
        "Hot"
    } else if celsius >= 20.0 {
        "Warm"
    } else if celsius >= 10.0 {
        "Mild"
    } else {
        "Cold"
    };

    println!("Label: {}", label);

    let mut count = 0;
    count = count + 1;

    println!("Counter is now {}", count);

    // Rust variables are immutable by default, so mut is needed to change count.
}
