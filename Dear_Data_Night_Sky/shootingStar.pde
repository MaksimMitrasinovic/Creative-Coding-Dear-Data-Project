class shootingStar {
  int size;
  int opacity;
  int posX = 0;
  int posY;
  float accelerationX;
  float accelerationY;
  float velocityX;
  float velocityY;
  float oldX;
  float oldY;
  int startTime = millis();

  shootingStar() {
    size = (int)random(3, 6);
    opacity = (int)random(200, 250);
    posY = (int)random(50, height);
    velocityX = (float)random(20, 30);
    velocityY = (float)random(-velocityX/2, -velocityX/2+10  );
    accelerationX = (float)random(0, 0);
    accelerationY = (float)random(0.25, 0.35);
    oldX = posX;
    oldY = posY;
  }
  void display() {//Run a simple projectile sim
    noStroke();
    strokeWeight(5);
    stroke(255, opacity);
    line(oldX, oldY, posX, posY);//Using line to make sure theres a complete trail and no stutter
    oldX = posX;
    oldY = posY;
    velocityX += accelerationX;
    posX += velocityX;
    velocityY += accelerationY;
    posY += velocityY;
    if (millis() - startTime > 10000) {//Manualy set distance to off the screen if taking too long, prevents stars not spawning
      posY = width + 100;
    }
  }
}
