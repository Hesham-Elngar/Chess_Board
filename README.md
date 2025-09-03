# Chess Board Generator ♟️

<img width="1400" height="720" alt="image" src="https://github.com/user-attachments/assets/4237ddcd-507e-430c-858b-64725b186f76" />

A beautiful Bash script that generates customizable ASCII chess boards in the terminal with visual enhancements and professional formatting. 🎨💻

Turns your boring terminal into a chess masterpiece! 🖼️👑
---

## Features

✨ **Visual Enhancements**
- Clean border design with headers and footers
- High-contrast color scheme (bright white and black)
- Properly spaced cells for better visibility

📊 **Functional Improvements**
- Column labels (A, B, C, ...)
- Row numbers
- Input validation for positive integers
- Professional error handling

🎨 **User Experience**
- Interactive prompt with clear instructions
- Success confirmation messages
- Polished terminal output
---

## Installation

1. Clone or download the script:
```bash
git clone https://github.com/Hesham-Elngar/Chess_Board.git
```

2.Make it executable:
```bash
chmod +x chessboard.sh
```

3.Run the script:
```bash
./chessboard.sh
```
---

## Usage
Simply run the script and enter the desired board size when prompted:

<img width="1919" height="995" alt="image" src="https://github.com/user-attachments/assets/3c34e5c5-9154-47cc-8f82-dde1ce164562" />


## How It Works
### The script uses:

ASCII character codes for column labels (A, B, C, ...)
ANSI escape codes for colored output (\e[107m for white, \e[40m for black)
Mathematical patterning ((row + col) % 2) for the checkerboard pattern
Input validation to ensure only positive integers are accepted

## Technical Details
### Color Codes Used:

```bash
\e[107m - Bright white background
\e[40m - Black background
\e[0m - Reset colors
```

---

### ASCII Generation:
Column labels are generated using:

```bash
letter=$(printf "\x$(printf %x $((64+col)))")
This converts numbers to their corresponding ASCII characters (65 = A, 66 = B, etc.)
```

### Customization 🎨⚙️

You can easily modify the script to:
- 🎨 Change colors (edit the `WHITE` and `BLACK` variables) → Make it pretty!
- 📏 Adjust cell width (modify the spaces in the echo commands) → Size matters!
- 🖼️ Add different border styles → Frame your masterpiece!
- 🌈 Implement custom color schemes → Unleash your inner artist!

## Requirements 📋✅

- **Bash shell** 🐚 (most Unix/Linux systems have this by default)
- **Terminal that supports ANSI color codes** 🎨 (most modern terminals do - if yours doesn't, time for an upgrade! 😄)

