// Noura Maher Mohamed - 692400276 - A3

struct Student {
    name: String,
    id: u32,
    grade: i32,
}

impl Student {
    fn is_passing(&self) -> bool {
        self.grade >= 50
    }

    fn describe(&self) {
        let status = if self.is_passing() {
            "passing"
        } else {
            "not passing"
        };

        println!(
            "{} (id {}): grade {}, status: {}",
            self.name, self.id, self.grade, status
        );
    }
}

fn main() {
    let s1 = Student {
        name: String::from("Amara Ndiaye"),
        id: 1001,
        grade: 72,
    };

    let s2 = Student {
        name: String::from("Jorge Alvarez"),
        id: 1002,
        grade: 45,
    };

    s1.describe();
    s2.describe();
}
