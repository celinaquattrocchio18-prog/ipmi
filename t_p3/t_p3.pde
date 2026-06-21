// https://youtu.be/ZGJ6Ne6AuvU
PImage imagentp3;
int columnas = 25;
int filas = 25;
float tamCelda = 400.0 / columnas;
float origenX = 400;   
float origenY = 0;
color colorVerde = color(38, 198, 134);
color colorAzul  = color(5, 105, 135);
color colorPuntoClaro  = color(250, 253, 255);
color colorPuntoOscuro = color(30, 48, 75);
float anguloRotacion = 0;    
float radioBulge = 90;       
int semillaColor = 0;        
float anguloOriginal;
float radioOriginal;
int semillaOriginal;

void setup() {
  size(800, 400);
  imagentp3 = loadImage("imagentp3.jpg");
  anguloOriginal = anguloRotacion;
  radioOriginal = radioBulge;
  semillaOriginal = semillaColor;
}

void draw() {
  background(245);
  image(imagentp3, 0, 0, 400, 400);
  dibujarIlusion(origenX, origenY, columnas, filas, tamCelda);
}

void dibujarIlusion(float x0, float y0, int cols, int filsTot, float tam) {
  float centroX = x0 + (cols * tam) / 2.0;
  float centroY = y0 + (filsTot * tam) / 2.0;
  pushMatrix();
  translate(centroX, centroY);
  rotate(anguloRotacion);
  for (int i = 0; i < cols; i++) {
    for (int j = 0; j < filsTot; j++) {
      float x = i * tam - (cols * tam) / 2.0;
      float y = j * tam - (filsTot * tam) / 2.0;
      if ((i + j) % 2 == 0) {
        fill(colorVerde);
      } else {
        fill(colorAzul);
      }
      noStroke();
      rect(x, y, tam, tam);
    }
  }
  for (int i = 0; i <= cols; i++) {
    for (int j = 0; j <= filsTot; j++) {
      float x = i * tam - (cols * tam) / 2.0;
      float y = j * tam - (filsTot * tam) / 2.0;
      float distanciaCentro = dist(x, y, 0, 0);
      color colorDelPunto = calcularColorPunto(i, j, distanciaCentro);
      fill(colorDelPunto);
      noStroke();
      ellipse(x, y, tam * 0.28, tam * 0.28);
    }
  }
  popMatrix();
}

color calcularColorPunto(int col, int fil, float distanciaCentro) {
  boolean patronBase = (col + fil) % 2 == 0;
  if (distanciaCentro < radioBulge) {
    patronBase = !patronBase;
  }
  if (patronBase) {
    return colorPuntoClaro;
  } else {
    return colorPuntoOscuro;
  }
}

void reiniciarPrograma() {
  anguloRotacion = anguloOriginal;
  radioBulge = radioOriginal;
  semillaColor = semillaOriginal;
}

void mouseDragged() {
  if (mouseX > 400) {
    anguloRotacion = map(mouseX, 400, width, -QUARTER_PI / 2, QUARTER_PI / 2);
    radioBulge = map(mouseY, 0, height, 40, 180);
  }
}

void mousePressed() {
  if (mouseX > 400) {
    semillaColor = semillaColor + 1;
    colorVerde = color(random(40, 120), random(150, 220), random(110, 180));
    colorAzul  = color(random(10, 60), random(70, 130), random(90, 160));
  }
}

void keyPressed() {
  if (key == 'r' || key == 'R') {
    colorVerde = color(38, 198, 134);
    colorAzul  = color(5, 105, 135);
    reiniciarPrograma();
  }
}
