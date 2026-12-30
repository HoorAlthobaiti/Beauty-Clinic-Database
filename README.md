# Fitness Class Booking System

A menu-driven console program written in 8086 Assembly. It lets the user view fitness classes, book spots, and see the total cost with an automatic discount.

## Features

- Display all classes with their ID, name, price, and available spots
- Book a class by entering its ID and the number of spots
- Reject invalid input: wrong menu choice, unknown class ID, non-numeric or zero quantity
- Reject bookings that exceed the available spots
- Apply a 10% discount when booking more than 5 spots
- Show a booking summary and update the remaining spots

## Classes

| ID  | Class   | Price per spot (SAR) | Initial spots |
|-----|---------|----------------------|---------------|
| 701 | Yoga    | 60                   | 20            |
| 702 | Pilates | 80                   | 15            |
| 703 | Zumba   | 50                   | 30            |
| 704 | Cycling | 70                   | 25            |
| 705 | Boxing  | 90                   | 12            |

## Example

Booking 6 spots in Cycling (ID 704), then choosing option 3:

```text
----- Booking Summary -----
Class      : Cycling
Quantity   : 6
Total      : 420 SAR
Discount   : 42 SAR
Final Cost : 378 SAR
Remaining  : 19 spots
```

## How to Run

1. Download `FITNESS.asm`.
2. Open it in an 8086 emulator such as emu8086.
3. Assemble and run the program.
4. Choose an option from 1 to 4.

## Code Structure

| Procedure         | Purpose                                                  |
|-------------------|----------------------------------------------------------|
| `MAIN`            | Shows the menu and handles the user's choice             |
| `DISPLAY_CLASSES` | Prints the class table                                   |
| `BOOK_CLASS`      | Reads and validates the class ID and quantity            |
| `CALCULATE_COST`  | Calculates the cost and discount, and updates the spots  |
| `READ_NUM`        | Reads a number of up to 4 digits and validates it        |
| `OUTDEC`          | Prints a decimal number                                  |
| `C_SHOW`          | Prints a message followed by a number                    |

## Concepts Used

- Arrays and indexed addressing
- Procedures and the stack
- Loops and conditional jumps
- Input and output with DOS interrupt `INT 21H`

## Limitations

- Data is kept in memory only, so spots reset when the program restarts.
- Only one booking can be pending at a time. A new booking replaces the previous one if option 3 was not chosen.
- Spots are deducted when the summary is displayed (option 3).
