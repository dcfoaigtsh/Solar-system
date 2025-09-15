class Planet {
  float radius;
  float angle;
  float distance;
  Planet[] planets;
  float orbitspeed;
  PVector v;
  PShape globe;
  
  Planet(float r, float d,float o, PImage img) {
    v = PVector.random3D();
    radius = r; 
    distance =  d;
    v.mult(distance);
    angle = random(TWO_PI);
    orbitspeed = o;
    noStroke();
    noFill();
    globe = createShape(SPHERE,radius);
    globe.setTexture(img);
  }
  
  void orbit(){
    angle = angle + orbitspeed;
    if(planets != null){
     for(int i=0; i <planets.length;i++){
       planets[i].orbit();
     }
    }
  }
  
  void spawnMoons(int total, int level) {
    planets = new Planet[total];
    usedTextures.clear();
    for (int i=0; i <planets.length; i++) {
      float r = radius/(level*2);
      float d = random((radius + r),(radius+r)*3);
      float o = random(-0.05, 0.05);
      int index;
      do {
        index = int(random(0, textures.length));
      } while (usedTextures.contains(index));

      usedTextures.add(index);
      planets[i] = new Planet(r, d, o, textures[index]);
      if(level < 1){
       int num = int(random(0,3)); 
      planets[i].spawnMoons(num, level+1);
     }
    }
  }

  void show() {
    pushMatrix();
    noStroke();
    PVector v2 = new PVector(1,0,1);
    PVector p = v.cross(v2);
    rotate(angle,p.x,p.y,p.z);
    stroke(255);
    translate(v.x,v.y,v.z);
    noStroke();
    fill(255);
    shape(globe);
    if (planets != null) {
      for (int i=0; i< planets.length; i++) {
        planets[i].show();
      }
    }
    popMatrix();
  }
}
