int lineSeed = (int)random(0, 999999999);

int startTime = millis();
int timeToReset = 5000;
int timePassed = millis();

boolean mouseReady = true;
boolean showScale = false;
boolean scalesUsed = false;

int scaleLineWidth = 6;
int xScaleWidth;
int yScaleWidth;

String[] days = {"Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"};
float[] scaleNumbers;
int startHour = 21;

String[] sleepDataRaw;

float[][] sleepDataProcessed;

float smallestTime = 99;
float largestTime = 0;

stellarLine line1;
stellarLine line2;

shootingStar shootingS1;

dataStar[] dataStars;


void setup() {
  size(1491, 700);
  background(82, 85, 144);
  frameRate(32);
  textAlign(CENTER, CENTER);

  xScaleWidth = width/7;//Sets up divisions for the scales
  yScaleWidth = height/5;

  line1 = new stellarLine(50, 30, 100);
  line2 = new stellarLine(50, 30, 100);

  shootingS1 = new shootingStar();

  sleepDataRaw = loadStrings("sleepDataUsable.csv");
  sleepDataProcessed = new float[sleepDataRaw.length][2];

  for (int i = 0; i < sleepDataRaw.length; i ++) {
    String[] tokenA = split(sleepDataRaw[i], ",");
    //Checks each time token to set the final upper and lower bounds for the Y-Axis
    float tokenAProc = timeProcessing(tokenA[0], 12);
    if (tokenAProc < smallestTime) {
      smallestTime = tokenAProc;
    }
    if (tokenAProc > largestTime) {
      largestTime = tokenAProc;
    }
    tokenAProc = timeProcessing(tokenA[1], 12);
    if (tokenAProc < smallestTime) {
      smallestTime = tokenAProc;
    }
    if (tokenAProc > largestTime) {
      largestTime = tokenAProc;
    }

    sleepDataProcessed[i][0] =  parseFloat(tokenA[0]);//saves into the final list to be used to assemble the data stars
    sleepDataProcessed[i][1] = parseFloat(tokenA[1]);
  }

  int minBound = (int)smallestTime + 12;//Processes the Y-Axis
  int maxBound = (int)largestTime + 12;
  startHour = minBound;

  scaleNumbers = new float[maxBound-minBound+1];//Sets the Y-Axis
  yScaleWidth = height/(1+maxBound-minBound);

  for (int i = maxBound-minBound; i >= 0; i--) {
    scaleNumbers[i] = (i+minBound)%24;//Displays the numbers
  }

  dataStars = new dataStar[sleepDataProcessed.length*2];//Initializes the object list with the amount of data from the user file
  for (int i = 0; i < sleepDataProcessed.length; i++) {
    int day = i % 7;//Calculates which day the data fits on, assumes you start on Monday
    float starHeight = (sleepDataProcessed[i][0] - startHour + 24) % 24;
    starHeight = height - (starHeight*yScaleWidth);//Ensures the Y position is in sync with the variable scale
    dataStars[i*2] = new dataStar(day, starHeight, 15, 18, 3, 255, 255, 125, 20, 255, 1, dataStars);
    starHeight = timeProcessing(str(sleepDataProcessed[i][1]), startHour);
    starHeight = height - (starHeight*yScaleWidth);
    dataStars[(i*2)+1] = new dataStar(day, starHeight, 15, 18, 3, 255, 255, 0, 20, 255, 1, dataStars);
  }
}


void draw() {
  println(int(frameRate));

  refresh();//Controls the active background
  smallStars();
  bigStars();
  brightStars();

  fill( 82, 85, 144, 7);//Constant fade out
  rect(0, 0, width, height);

  helpButton();
  resetButton();
  line1.display();//Triggers the advanced background elements
  line2.display();
  shootingS1.display();

  for (int i=0; i<dataStars.length; i++) {
    dataStars[i].display();//Displayes each data star
  }
}


void refresh() {
  timePassed = millis();
  if (timePassed - startTime >= timeToReset) {
    lineSeed = (int)random(0, 100000);//Switches all the random values
    startTime = millis();

    line1 = new stellarLine(50, 30, 100);//Makes new lines as the old ones slowly fade out
    line2 = new stellarLine(50, 30, 100);

    if (shootingS1.posY > width) {
      shootingS1 = new shootingStar();//Spwans new star if the old one is off screen
    }
  }
}


void helpButton() {//Set up for the show scale button
  int posX = 20;
  int posY = 20;
  int size = 25;
  noStroke();
  fill(255);
  circle(posX, posY, size);
  fill(0);
  textSize(size);

  text("?", posX, posY);
  buttonCheck(posX, posY, size, "help");
  if (showScale == true) {
    scales();
    scalesUsed = true;
  } else if (scalesUsed == true) {
    scalesHide();
    scalesUsed= false;
  }
}


void resetButton() {//Setup for the clear background button
  int posX = width - 20;
  int posY = height - 20;
  int size = 25;
  noStroke();
  fill(214, 0, 79);
  circle(posX, posY, size);
  fill(0);
  textSize(size);
  text("X", posX, posY);
  buttonCheck(posX, posY, size, "reset");
}
//Buttons could be objects but works fine as theres not many

void scales() {
  noStroke();
  for (int i = 1; i <= scaleNumbers.length; i ++) {//Displays the lines and lables for the Y-Axis
    if (i <  scaleNumbers.length) {
      fill( 110, 85, 170, 150);
      rect(0, i*yScaleWidth, width, scaleLineWidth);
    }

    textSize(17);
    fill(255, 80);
    text(String.format("%05.2f", scaleNumbers[scaleNumbers.length-(i)]), 30, (i*yScaleWidth)-10);
  }

  for (int i = 1; i <= 7; i ++) {//Displays the lines and lables for the X-Axis
    if (i < 7) {
      fill( 130, 85, 170, 140);
      rect(i*xScaleWidth, 0, scaleLineWidth, height);
    }

    textSize(30);
    fill(255, 80);
    text(days[i-1], (i*xScaleWidth)-30, 30);
  }
}


void scalesHide() {//Goes over the scales with the background colour to hide them immediatly
  noStroke();
  for (int i = 1; i <= 7; i ++) {
    if (i < 7) {
      fill(  82, 85, 144);
      rect(i*xScaleWidth, 0, scaleLineWidth, height);
    }
    fill( 82, 85, 144);
    rectMode(CENTER);
    rect((i*xScaleWidth)-30, 30, 50, 25);
    rectMode(CORNER);
  }
  for (int i = 1; i <= scaleNumbers.length; i ++) {
    if (i < scaleNumbers.length) {
      fill(  82, 85, 144);
      rect(0, i*yScaleWidth, width, scaleLineWidth);
    }

    fill( 82, 85, 144);
    rectMode(CENTER);
    rect( 30, (i*yScaleWidth)-10, 50, 20);
    rectMode(CORNER);
  }
}


void buttonCheck(int xCoord, int yCoord, int maxDist, String func) {
  if (mousePressed && mouseReady == true) {
    if (dist(mouseX, mouseY, xCoord, yCoord) <= maxDist) {//Checks if the cursor is over the button, each one passes its own Co-ordinates
      if (func == "help") {//Checks which function should be exacuted
        showScale = !showScale;
        mouseReady = false;
      } else if (func == "reset") {
        fill( 82, 85, 144);//Sets the background to a solid colour for one frame effectively clearing it
        rect(0, 0, width, height);
        mouseReady = false;
      }
    }
  }
}


void mouseReleased() {//Ensures that holding the buttons doesnt repeatedly press them
  mouseReady = true;
}


void smallStars() {
  randomSeed(lineSeed);//Ensures that positions are only randomised when the BG refreshes
  int amount = 9000;
  noStroke();

  for (int i = 1; i <= amount; i++) {
    fill( 255, 255, 255, (int)random(10, 20));//Adds variation to opacity
    rect((int)random(0, width), (int)random(0, height), 1, 1);//Can be displayed anywhere on the screen
  }
}


void bigStars() {

  randomSeed(lineSeed);
  int amount = 3000;
  noStroke();

  for (int i = 1; i <= amount; i++) {
    fill( 255, 255, 255, (int)random(10, 20));
    rect((int)random(0, width), (int)random(0, height), (int)random(2, 4), (int)random(2, 4));//Same as the small star but also randomises size
  }
}


void brightStars() {
  int amount = 500;
  fill(255, 240, 75, 10);
  randomSeed(lineSeed);
  noStroke();

  for (int i = 1; i <= amount; i++) {
    rect((int)random(0, width), (int)random(0, height), (int)random(4, 5), (int)random(4, 5));//Same but bigger
  }
}


float timeProcessing(String inpTime, int beginTime) {//Cleans up the setup function as it uses this calculation often
  return (parseFloat(inpTime) - beginTime + 24) % 24;
}
