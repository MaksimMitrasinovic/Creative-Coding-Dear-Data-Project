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
  int sizeLvl;

  dataStar(int newColumn, float newMiddleY, int newSizeX, int newSizeY, int newDepth, int newR, int newG, int newB, int newOpacity, int newStroCol, int newStroWei, dataStar[] previous) {
    middleY = newMiddleY;
    sizeX = newSizeX;
    sizeY = newSizeY;
    column = newColumn;
    middleX = (int)random(xScaleWidth*column+sizeX, xScaleWidth*(column+1)-sizeX);
    depth = newDepth;
    r = newR;
    g = newG;
    b = newB;
    opacity = newOpacity;
    stroCol = newStroCol;
    stroWei = newStroWei;
    prevStars = previous;
    hide = false;
    sizeLvl = 1;
    if (prevStars != null) {
      for (int i=0; i < prevStars.length; i++) {
        if (prevStars[i]!= null) {
          float difX = middleX - prevStars[i].returnXPos();
          float difY = middleY - prevStars[i].returnYPos();
          if (sqrt((difX*difX)+(difY*difY)) <= sizeX+5) {
            hide = true;
            prevStars[i].incSize();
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

      beginShape();
      vertex(middleX, middleY-sizeY);
      quadraticVertex(middleX-depth, middleY-depth, middleX-sizeX, middleY);
      quadraticVertex(middleX-depth, middleY+depth, middleX, middleY+sizeY);
      quadraticVertex(middleX+depth, middleY+depth, middleX+sizeX, middleY);
      quadraticVertex(middleX+depth, middleY-depth, middleX, middleY-sizeY);

      endShape(CLOSE);
    }
  }
  public int returnXPos() {
    return middleX;
  }
  public float returnYPos() {
    return middleY;
  }
  public void incSize() {
    sizeX += 3*sizeLvl;
    sizeY += 3*sizeLvl;
    stroWei += 1*sizeLvl;
    opacity += 10*sizeLvl;
    sizeLvl += 1;
  }
}
