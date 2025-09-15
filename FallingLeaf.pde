class FallingLeaf {
  float x;
  float y;
  float dist;
  float size;
  float preDist;
  float speedY;

  FallingLeaf() {
    x = random(-width/2, width/2);
    y = random(-height, height);
    dist = random(width/2);
    preDist = dist;
    size = random(10, 20);
    speedY = random(1, 3);
  }

  void fall() {
    y += speedY;
    if (y > height) {
      y = random(-50, 0);
    }
  }

  void display() {
    fill(255, 165, 0);

    float sx = map(x/dist, 0, 1, 0, width/2);
    float sy = map(y/dist, 0, 1, 0, height/2);
    size = map(dist, 0, width/2, 20, 1);
    beginShape();
    vertex(sx, sy);
    bezierVertex(sx - 6, sy - 15, sx - 12, sy - 20, sx - 5, sy - 30);
    bezierVertex(sx, sy - 25, sx + 5, sy - 30, sx + 5, sy - 15);
    bezierVertex(sx + 5, sy - 30, sx + 10, sy - 20, sx + 6, sy - 15);
    bezierVertex(sx + 10, sy - 20, sx + 5, sy - 15, sx, sy);
    endShape();
    
    float px = map(x/preDist, 0, 1, 0, width/2);
    float py = map(y/preDist, 0, 1, 0, height/2);
    stroke(255);
    line(px, py, sx, sy);
    preDist = dist;
  }
}
