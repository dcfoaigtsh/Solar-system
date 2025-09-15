class Star{
  float x;
  float y;
  float dist;
  float size;
  float preDist;
  
  Star(){
    x = random(-width/2, width/2);
    y = random(-height/2, height/2);
    dist = random(width/2);
    preDist = dist;
  }
  
  void move(){
    dist = dist - speed;
    if(dist<1){
    x = random(-width/2, width/2);
    y = random(-height/2, height/2); 
    dist = width/2;
    preDist = dist;
  }
  } 
  
  void show(){
    fill(255);
    float sx = map(x/dist, 0,1,0,width/2);
    float sy = map(y/dist, 0,1,0,height/2);
    size = map(dist,0, width/2,20,1);
    circle(sx, sy, size/2.5);
   
    float px = map(x/preDist, 0, 1, 0,width/2);
    float py = map(y/preDist, 0, 1, 0,height/2);
    stroke(255);
    line(px, py,sx ,sy);
    preDist = dist;
  }
}
