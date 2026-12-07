class dataStar {
  int column;
  int middleX;
  float middleY;
  int sizeX;
  int sizeY;
  int depth;
  int r;
  int g;
  int b;
  int opacity;
  int stroCol;
  int stroWei;
  dataStar[] prevStars;
  boolean hide;
  int sizeLvl;//Stores how many times a star has overlapped

  dataStar(int newColumn, float newMiddleY, int newSizeX, int newSizeY, int newDepth, int newR, int newG, int newB, int newOpacity, int newStroCol, int newStroWei, dataStar[] previous) {
    middleY = newMiddleY;
    sizeX = newSizeX;
    sizeY = newSizeY;
    column = newColumn;//Allows the X-Axis to vary within each column, ensuring  stars dont spawn in straight lines
    middleX = (int)random(xScaleWidth*column+sizeX, xScaleWidth*(column+1)-sizeX);
    depth = newDepth;
    r = newR;
    g = newG;
    b = newB;
    opacity = newOpacity;
    stroCol = newStroCol;
    stroWei = newStroWei;
    prevStars = previous;//Loads all the previous stars
    hide = false;
    sizeLvl = 1;
    if (prevStars != null) {//Checks how close each star is to the pervious ones
      for (int i=0; i < prevStars.length; i++) {
        if (prevStars[i]!= null) {
          float difX = middleX - prevStars[i].returnXPos();
          float difY = middleY - prevStars[i].returnYPos();
          if (sqrt((difX*difX)+(difY*difY)) <= sizeX+5) {
            hide = true;
            prevStars[i].incSize();//If a star is too close, hide it and make the new one bigger to represent dense data
          }
        }
      }
    }
  }

  void display() {
    if (hide == false) {
      fill(r, g, b, opacity);
      stroke(stroCol);
      strokeWeight(stroWei);

      beginShape();//Defines the star shape
      vertex(middleX, middleY-sizeY);
      quadraticVertex(middleX-depth, middleY-depth, middleX-sizeX, middleY);
      quadraticVertex(middleX-depth, middleY+depth, middleX, middleY+sizeY);
      quadraticVertex(middleX+depth, middleY+depth, middleX+sizeX, middleY);
      quadraticVertex(middleX+depth, middleY-depth, middleX, middleY-sizeY);

      endShape(CLOSE);
    }
  }
  public int returnXPos() {//Getter for checking distances
    return middleX;
  }
  public float returnYPos() {
    return middleY;
  }
  public void incSize() {//Increased the size and stroke of overlapped stars
    sizeX += 5*sizeLvl;
    sizeY += 5*sizeLvl;
    stroWei += 1*sizeLvl;
    opacity += 10*sizeLvl;
    sizeLvl += 1;
  }
}
