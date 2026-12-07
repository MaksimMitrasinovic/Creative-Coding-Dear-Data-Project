class stellarLine {
  int lineWidth;
  int lineRigidity;//Defines how far up or down each node can go compared to the last one
  int bendAmount;
  int newY;

  int[] yPositions;

  int firstX =  -200;
  int lastX = width + 200;
  int newX = firstX;
  int[] xPositions;

  stellarLine(int newWidth, int newRigid, int newBend) {
    bendAmount = newBend;
    yPositions = new int[bendAmount+1];//Iniializes the lists that hold the line structures
    xPositions = new int[bendAmount+1];
    newY = (int)random(0, height);
    lineWidth = newWidth;
    lineRigidity =  newRigid;

    yPositions[0] = newY;
    for (int i = 1; i <= bendAmount; i++) {
      newY += (int)random(-lineRigidity, lineRigidity);//Handles the Y variation
      yPositions[i] = newY;
    }
    xPositions[0] = firstX;

    for (int i = 1; i <= bendAmount; i++) {
      newX += (lastX-firstX)/bendAmount;//Forms the turning points at regular intervals
      xPositions[i] = newX;
    }
  }
  void display() {
    fill(200, 85, 144, 5);
    stroke(82, 85, 144, 6);
    strokeWeight(lineWidth/4);
    beginShape();
    vertex(xPositions[0], yPositions[0]);
    for (int i = 1; i <= bendAmount; i+=2) {//Iterates in twos to not call the same Co-ords twice
      quadraticVertex(xPositions[i], yPositions[i], xPositions[i+1], yPositions[i+1]);//Forms each vertex for the top line
    }
    vertex(xPositions[bendAmount], yPositions[bendAmount]+lineWidth);
    for (int i = bendAmount-1; i >= 0; i-=2) {//Iterates backward through each vertex
      quadraticVertex(xPositions[i], yPositions[i]+lineWidth, xPositions[i-1], yPositions[i-1]+lineWidth);//Vertexes are moved down by lineWidth
    }
    endShape(CLOSE);
  }
}
