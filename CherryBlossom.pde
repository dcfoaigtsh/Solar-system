class CherryBlossom {
  float x;
  float y;
  float dist;
  float size;
  float preDist;
  float speedY;

  CherryBlossom() {
    x = random(-width/2, width/2);
    y = random(-height, height);
    dist = random(width/2);
    preDist = dist;
    size = random(5, 15); 
    speedY = random(1, 3);
  }

  void fall() {
    y += speedY;
    if (y > height) {
      y = random(-50, 0);
    }
  }

  void display() {
    fill(255, 182, 193); 
    float sx = map(x/dist, 0, 1, 0, width/2);
    float sy = map(y/dist, 0, 1, 0, height/2);
    size = map(dist, 0, width/2, 15, 5); 
   
    beginShape();
    for (float i = 0; i < TWO_PI; i += PI/6) {
      float radius = 12 + 7 * cos(3 * i);  
      float petalX = x + radius * cos(i);
      float petalY = y + radius * sin(i);
      curveVertex(petalX, petalY);
    }
    endShape(CLOSE);
    
    float px = map(x/preDist, 0, 1, 0, width/2);
    float py = map(y/preDist, 0, 1, 0, height/2);
    stroke(255);
    line(px, py, sx, sy);
    preDist = dist;
  }
}
