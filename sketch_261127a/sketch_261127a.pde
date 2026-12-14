//yayayay assignment

Ship ship;

void setup(){
size (400,400);
ship = new Ship();
}

void draw(){
  background(0);
  ship.move();
  ship.display();
}
