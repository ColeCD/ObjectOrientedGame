Ship ship;

void setup(){
size (400,400);
//determines where the ship is
ship = new Ship(width/2, height/2);
}

void draw(){
  background(0);
  ship.move();
 
}
// if these keys are pressed, the ship will be able to move
void keyPressed(){
  if(keyCode == LEFT){
   ship.turnLeft = true; 
  }
  if(keyCode == RIGHT){
    ship.turnRight = true;
  }
  if(keyCode == UP){
  ship.goingForward = true;
  } 
}
//when these keys are not being pressed nothing will happen
 void keyReleased(){
   if(keyCode == LEFT){
     ship.turnLeft = false;
   }
   if(keyCode == RIGHT){
     ship.turnRight = false;
   }
   if(keyCode == UP){
     ship.goingForward = false;
   }
 }
