class Ship {
  
  PVector speedForward;
  PVector position;
  PVector velocity;
  
  float forward;
  float forwardSpeed = 1;
  float turning = 0;
  float turnSpeed = 0.1;
  
  boolean goingForward = false;
  boolean turnRight = false;
  boolean turnLeft = false;
 
Ship(float x, float y){
  position = new PVector(x, y);
  velocity = new PVector(0, 0);
  speedForward = new PVector(0, 0);
}
// this allows it to rotate
void move(){
  if(turnLeft == true){
    turning -= turnSpeed;
  }
  if(turnRight == true){
    turning += turnSpeed;
  }
 
 //if the ship is moving it will move at the amount of variable forwardSpeed. If not, it will move 0 
  if(goingForward == true) {
    forward = forwardSpeed;
  }
  else{
    forward = 0;
  }
speedForward = new PVector(0, forward);
 speedForward.rotate(turning);
 //position will be updated when the ship moves forward using velocity
 position.add(velocity);
  
  //only the shape in display will be rotated, nothing else. 
  pushMatrix();
  translate(position.x, position.y);
  rotate(turning);
  display();
  popMatrix();
  }
  
  //draws the ship
void display(){
  fill(255,255,255);
  stroke(255);
  triangle(-20,0,20,-15,20,15);
  }
}
