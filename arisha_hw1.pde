int seed = 1234;                   // declare seed globally, meaning all parts of sketch can access (think ab how it's put before setup!!)
int spacing = 40;                  //grid spacing
float prevX, prevY;                //mouse location
float circleSize = 100;            // current circle size, reference for burst shapes
float targetSize;                  // target size dependent on mouse speed, reference for burst shapes
color bgColor = color(34, 38, 46); //dark gray,  

void setup() {
  size(840, 600);
  noStroke();
  prevX = mouseX; //mouse location
  prevY = mouseY; //mouse location
}

void draw() {
  background(bgColor); // background color can change, originally set to be dark gray
  randomSeed(seed); // sets the seed for reproducibility --> meaning shapes stay static unless the seed changes (which is why it's set as global variable)
  stroke(126);
  
                  // SCATTERED TRIANGLES               
// triangle #1: top left quadrant
fill(random(0, 255), random(0, 255), random(0, 255), random(220, 240)); // generates random color
  triangle(random(0, width/2), random(0, height/2), random(0, width/2), random(0, height/2), random(0, width/2), random(0, height/2));
        
// triangle #2: bottom right quadrant
//random(width/2, width) picks a random x coordinate from the right half of the canvas --> this is a range basically
fill(random(0, 255), random(0, 255), random(0, 255), random(220, 240)); // generates random color
  triangle (random(width/2, width), random(height/2, height), random(width/2, width), random(height/2, height), random(width/2, width), random(height/2, height));
  
//triangle #3: top right quadrant
fill(random(0, 255), random(0, 255), random(0, 255), random(220, 240)); // generates random color
  triangle (random(width/2, width), random(0, height/2), random(width/2, width), random(0, height/2), random(width/2, width), random(0, height/2));
  
                  // SCATTERED CIRCLES/ELLIPSE
blendMode(ADD); // changes overlapping areas to be brighter

         //small circles
for (int i = 0; i < 6; i++) { // 6 circles
fill(random(255), random(255), random(255), random(220, 240)); // transparency is apparent, helps blend mode pop
  ellipse(random(width), random(height), 50, 50); // size of the circles will be the same, the placement is random
  }

        //medium circles
for (int i = 0; i < 5; i++) { //5 circles
fill(random(255), random(255), random(255), random(220, 240));
  ellipse(random(width), random(height), 80, 80);
  }
  
        //large circles
for (int i = 0; i < 4; i++) { //4 circles
fill(random(255), random(255), random(255), random(220, 240));
  ellipse(random(width), random(height), 110, 110);
  }           
               
                   //GRID LINES
// vertical lines
  for (int x = 0; x <= width/2; x += spacing) { // vertical lines created on the LEFT part of canvas, spaces between lines = 40 pixels
    line(x, 0, x, height);
  }

  // horizontal lines
  for (int y = 0; y <= height; y += spacing) { // horizontal lines stretch across canvas, spaces between lines = 40 pixels
    line(0, y, width, y);
  }
                   
                    // SQUARES (snapped to grid)
  for (int i = 0; i < 6; i++) { // 6 squares
    float x = int(random(width) / spacing) * spacing; // dividing by spacing, using integers, & multiplying by spacing --> snaps shape to nearest grid line
    float y = int(random(height) / spacing) * spacing; // same reasoning
    fill(random(255), random(255), random(255), random(220, 240));
      rect(x, y, 110, 110);
  }
  
                    // MAKING SHAPES SHIFT USING DELTA                 
// calculate mouse movement speed
  float speed = dist(mouseX, mouseY, prevX, prevY);

// map speed so: slow → small, fast → big
  targetSize = map(speed, 0, 50, 50, 800); // converts speed into size
  targetSize = constrain(targetSize, 50, 800); // makes sure shape doesn't go crazy

// smooth transition
  circleSize = lerp(circleSize, targetSize, 0.05); // smaller the number, slower it is

// "burst" circle
  fill(50, 105, 235, 200); // blue 
  noStroke();
    ellipse(800, 560, circleSize, circleSize);
  
//"burst" rectangle
  fill(255, 100, 50, 200); // orange
  noStroke();
    rect(0, 0, circleSize, circleSize);

// update prev mouse position
  prevX = mouseX;
  prevY = mouseY;

// text showing "burst" details
  fill(255);
    text("mouse speed: " + nf(speed, 1, 2), 20, 20);
    text("circle size: " + nf(circleSize, 1, 2), 20, 40); // nf = 2 demical places
}  

// because both shapes are sized with "circleSize, it ensures that they're in movement together when you move the mouse 

                  //KEYBOARD & MOUSE INTERACTION PORTIONS
void keyPressed() {
  if (key == 'c') { 
    seed = int(random(10000)); // generates new seed, basically means new shapes all around when "c" key is pressed
    redraw(); // refreshes the canvas (i'm not using noLoop, but putting it here to keep things seamless)
  }
}

void mousePressed() {
    bgColor = color(random(255), random(255), random(255)); // new random background color
    redraw(); // refreshes canvas
}

 
