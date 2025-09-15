import peasy.*;
import java.util.ArrayList;

Planet sun;
PeasyCam cam;

PImage sunTexture;
PImage[] textures = new PImage[7];
ArrayList<Integer> usedTextures = new ArrayList<Integer>();
int numMoons = 7;

Star[] stars = new Star[200];
float speed;

final int STARS_MODE = 0;
final int SNOWFLAKES_MODE = 1;
final int LEAVES_MODE = 2;
final int CHERRY_BLOSSOM_MODE = 3;
final int RAIN_DROPS_MODE = 4;

int currentBackgroundMode = STARS_MODE;
ArrayList<Snowflake> snowflakes = new ArrayList<Snowflake>();
ArrayList<FallingLeaf> leaves = new ArrayList<FallingLeaf>();
ArrayList<Raindrop> raindrops = new ArrayList<Raindrop>();
CherryBlossom[] blossoms;

void setup() {
  size(700, 700, P3D);
  sunTexture = loadImage("sun.jpg");
  textures[0] = loadImage("mars.jpg");
  textures[1] = loadImage("earth.jpg");
  textures[2] = loadImage("mercury.jpg");
  textures[3] = loadImage("venus.jpg");
  textures[4] = loadImage("jupiter.jpg");
  textures[5] = loadImage("saturn.jpg");
  textures[6] = loadImage("uranus.jpg");
  cam = new PeasyCam(this, 500);
  sun = new Planet(50, 0, 0.01, sunTexture);
  sun.spawnMoons(numMoons, 1);
  for (int i=0; i<stars.length; i++) {
    stars[i]=new Star();
  }
  for (int i = 0; i < 100; i++) {
    snowflakes.add(new Snowflake());
    leaves.add(new FallingLeaf());
    raindrops.add(new Raindrop());
  }
  blossoms = new CherryBlossom[20];
  for (int i = 0; i < blossoms.length; i++) {
    blossoms[i] = new CherryBlossom();
  }
}

void draw() {
  handleBackgroundMode(); 
  setCanvasBackgroundColor();
  lights();
  sun.show();
  sun.orbit();
  drawStars();
  drawBackgroundMode();
}

void drawStars() {
  speed = map(mouseX, 0, width, 0, 10);
  for (int i = 0; i < stars.length; i++) {
    stars[i].move();
    stars[i].show();
  }
}

void handleBackgroundMode() {
  switch (currentBackgroundMode) {
    case SNOWFLAKES_MODE:
      for (Snowflake snowflake : snowflakes) {
        snowflake.fall();
      }
      break;
    case LEAVES_MODE:
      for (FallingLeaf leaf : leaves) {
        leaf.fall();
      }
      break;
    case CHERRY_BLOSSOM_MODE:
      for (CherryBlossom blossom : blossoms) {
        blossom.fall();
      }
      break;
    case RAIN_DROPS_MODE:
      for (Raindrop raindrop : raindrops) {
        raindrop.fall();
      }
      break;
    default:
      break;
  }
}

void setCanvasBackgroundColor() {
  switch (currentBackgroundMode) {
    case STARS_MODE:
      background(0);  
      break;
    case CHERRY_BLOSSOM_MODE:
      background(155, 82, 93);  
      break;
    case RAIN_DROPS_MODE:
       background(50, 50, 155);
      break;
    case LEAVES_MODE:
      background(150, 100, 0);
      break;
    case SNOWFLAKES_MODE:
      background(150, 200, 255);
      break;
    default:
      background(0);  
      break;
  }
}

void drawBackgroundMode() {
  switch (currentBackgroundMode) {
    case SNOWFLAKES_MODE:
      drawSnowflakes();
      break;
    case LEAVES_MODE:
      drawLeaves();
      break;
    case CHERRY_BLOSSOM_MODE:
      drawCherryBlossoms();
      break;
    case RAIN_DROPS_MODE:
      drawRaindrops();
      break;
    default:
      break;
  }
}

void drawSnowflakes() {
  for (Snowflake snowflake : snowflakes) {
    snowflake.fall();
    snowflake.display();
  }
}

void drawLeaves() {
  for (FallingLeaf leaf : leaves) {
    leaf.fall();
    leaf.display();
  }
}

void drawCherryBlossoms() {
  for (CherryBlossom blossom : blossoms) {
    blossom.fall();
    blossom.display();
  }
}

void drawRaindrops() {
  for (Raindrop raindrop : raindrops) {
    raindrop.fall();
    raindrop.display();
  }
}

void keyPressed() {
  if ((key == 'O' || key == 'o') && numMoons < 7) {
    numMoons++;
    sun.spawnMoons(numMoons, 1);
  } else if ((key == 'P' || key == 'p') && numMoons > 1) {
    numMoons--;
    sun.spawnMoons(numMoons, 1);
  } else if (key == '1') {
    background(0);
    currentBackgroundMode = STARS_MODE;
  } else if (key == '2') {
    currentBackgroundMode = CHERRY_BLOSSOM_MODE;
  } else if (key == '3') {
    currentBackgroundMode = RAIN_DROPS_MODE;
  } else if (key == '4') {
    currentBackgroundMode = LEAVES_MODE;
  } else if (key == '5') {
    currentBackgroundMode = SNOWFLAKES_MODE;
  }
}
