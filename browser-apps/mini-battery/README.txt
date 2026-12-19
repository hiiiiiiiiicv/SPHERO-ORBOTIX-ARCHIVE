Sphero Mini Battery - shows the Mini's battery as a percentage.

HOW TO RUN (Windows)
  1. Unzip this folder.
  2. Double-click start.cmd (leave its window open). The page opens at
     http://localhost:8643/ - use Chrome or Edge (Web Bluetooth).
  3. Wake the Mini, press Connect, pick the SM-.... ball.

WHAT IT SHOWS (refreshed every 3 seconds)
  - The Mini's own battery percentage, if its firmware answers that command.
  - Otherwise an estimate from the battery voltage (average of the last 8
    readings, on a LiPo discharge curve), to one decimal place.
  - The voltage, the estimate, and the Mini's low/critical battery state.
  The voltage reads a bit lower while the ball is driving and higher while
  it charges, so the estimate is most accurate with the ball sitting still.

If a reading stays "--", open "Bluetooth log" at the bottom and send me
what it says.
