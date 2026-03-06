import algorithms.noise.*;
import java.util.ArrayList;

OpenSimplex2S generator;
OpenSimplexNoiseKS generator2;
int nRows = 70;
float rez;
float rezFactor = 0.96;

float theta;
float sf = 0.007f;
float tf = 0.59f;
float sf2 = 0.015f;

float offset1 = 0;
float start1 = PI/2;

float offset2 = TWO_PI / 3;
float start2 = 7 * PI / 6;

float offset3 = 2 * TWO_PI / 3;
float start3 = 5 * PI / 6;

int loopFrames = 240;
int startFrame = 500;
boolean recording = true;

float multFactor = 200;
float randOffset = 0.28;

float powFactor = 1 / 1.2;
int seed = 69;

float a = 2;
float b = 0.5;
float margin = 0.1;

float pathSteps = 100;
float maxNoise = 15;

float maxDiff = TWO_PI / 8;

public void setup() {
    size(1080, 1080, P2D);
    frameRate(60);
    smooth(4);
    generator = new OpenSimplex2S();
    generator2 = new OpenSimplexNoiseKS(seed);

    noStroke();
    fill(255);
    background(0);
    blendMode(ADD);
    rez = float(width) / nRows;
}

void drawCircPath(float x, float y) {
    noFill();
    strokeWeight(4);

    for (int col = 0; col < 3; col++) {
        stroke(col == 0 ? 255 : 0, col == 1 ? 255 : 0, col == 2 ? 255 : 0);
        beginShape();
        for (float beta = 0; beta < TWO_PI; beta += TWO_PI / pathSteps) {
            float diff = abs(theta - beta);
            if (diff > PI) {
                diff = TWO_PI - diff;
            }
            float noise = 0;
            float r = margin * width * a / 4.0;
            if (diff < maxDiff) {
                noise = maxNoise * map(diff, 0, maxDiff, 1.0, 0.0) * (float)(generator2.eval(col * 1000 + (x + r * cos(beta)) * sf * 4, (y + r * sin(beta)) * sf * 4, tf * cos(theta), tf * sin(theta)));
            }
            vertex(x + (r + noise) * cos(beta), y + (r + noise) * sin(beta));
        }
        endShape(CLOSE);
    }

    noStroke();
    fill(255);
}

void drawSquarePath(float x, float y) {
    noFill();
    strokeWeight(4);

    for (int col = 0; col < 3; col++) {
        stroke(col == 0 ? 255 : 0, col == 1 ? 255 : 0, col == 2 ? 255 : 0);
        beginShape();
        for (float beta = 0; beta < TWO_PI; beta += TWO_PI / pathSteps) {
            float diff = abs(theta - beta);
            if (diff > PI) {
                diff = TWO_PI - diff;
            }
            float noise = 0;
            float r = 500 * margin * (a / (abs(cos(beta) - sin(beta)) + abs(cos(beta) + sin(beta))));
            if (diff < maxDiff) {
                noise = maxNoise * map(diff, 0, maxDiff, 1.0, 0.0) * (float)(generator2.eval((col + 3) * 1000 + (x + r * cos(beta)) * sf * 4, (y + r * sin(beta)) * sf * 4, tf * cos(theta), tf * sin(theta)));
            }
            vertex(x + (r + noise) * cos(beta), y + (r + noise) * sin(beta));
        }
        endShape(CLOSE);
    }

    noStroke();
    fill(255);
}

void drawEllipsePath(float x, float y) {
    noFill();
    strokeWeight(4);

    for (int col = 0; col < 3; col++) {
        stroke(col == 0 ? 255 : 0, col == 1 ? 255 : 0, col == 2 ? 255 : 0);
        beginShape();
        for (float beta = 0; beta < TWO_PI; beta += TWO_PI / pathSteps) {
            float diff = abs(theta - beta);
            if (diff > PI) {
                diff = TWO_PI - diff;
            }
            float noise = 0;
            float r = 500 * margin * (a * b * 1.5 / sqrt(b * b * 1.5 * 1.5 * cos(beta) * cos(beta) + a * a * sin(beta) * sin(beta)));
            if (diff < maxDiff) {
                noise = maxNoise * map(diff, 0, maxDiff, 1.0, 0.0) * (float)(generator2.eval((col + 6) * 1000 + (x + r * cos(beta)) * sf * 4, (y + r * sin(beta)) * sf * 4, tf * cos(theta), tf * sin(theta)));
            }
            vertex(x + (r + noise) * cos(beta), y + (r + noise) * sin(beta));
        }
        endShape(CLOSE);
    }

    noStroke();
    fill(255);
}

void drawEightPath(float x, float y) {
    noFill();
    strokeWeight(4);

    for (int col = 0; col < 3; col++) {
        stroke(col == 0 ? 255 : 0, col == 1 ? 255 : 0, col == 2 ? 255 : 0);
        beginShape();
        for (float beta = 0; beta < TWO_PI; beta += TWO_PI / pathSteps) {
            float diff = abs(theta - beta);
            float beta2 = beta + PI / 2;
            if (beta2 > TWO_PI) beta2 -= TWO_PI;
            if (beta2 < PI) beta2 = map(beta2, 0, PI, -PI / 4, PI / 4);
            else beta2 = map(beta2, PI, TWO_PI, 3 * PI / 4, 5 * PI / 4);
            if (diff > PI) {
                diff = TWO_PI - diff;
            }
            float noise = 0;
            float r = 500 * margin * sqrt(a * a * abs(cos(2 * beta2)));
            if (diff < maxDiff) {
                noise = maxNoise * map(diff, 0, maxDiff, 1.0, 0.0) * (float)(generator2.eval((col + 9) * 1000 + (x + r * cos(beta2)) * sf * 4, (y + r * sin(beta2)) * sf * 4, tf * cos(theta), tf * sin(theta)));
            }
            vertex(x + (r + noise) * cos(beta2), y + (r + noise) * sin(beta2));
        }
        endShape(CLOSE);
    }

    noStroke();
    fill(255);
}

public void draw() {
    int current_frame = (frameCount - 1) % loopFrames;
    theta = map(current_frame, 0, loopFrames, 0, TWO_PI);
    background(0);

    for (float i = width * margin + rez / 2; i < width * 0.5 - width * margin; i += rez) {
        for (float j = height * (margin - 0.05) + rez / 2; j < height * 0.5 - height * (margin + 0.05); j += rez) {
            //circle
            float circleRand = (float)(generator2.eval(i * sf, j * sf, tf * cos(theta) * a, tf * sin(theta) * a));
            if (circleRand > 0) {
                float circ = rez;
                if (circleRand < 0.2) {
                    circ = map(circleRand, 0, 0.2, 0, rez);
                }
                circle(i, j, circ);
            }

            drawCircPath(width * 0.25, height * 0.45);

            //square
            float r = a / (abs(cos(theta) - sin(theta)) + abs(cos(theta) + sin(theta)));
            float x = r * cos(theta);
            float y = r * sin(theta);

            float squareRand = (float)(generator2.eval((width / 2.0 + i) * sf, j * sf, tf * x, tf * y));
            if (squareRand > 0) {
                float circ = rez;
                if (squareRand < 0.2) {
                    circ = map(squareRand, 0, 0.2, 0, rez);
                }
                circle(width / 2.0 + i, j, circ);
            }

            drawSquarePath(width - width * 0.25, height * 0.45);

            //ellipse
            r = a * b / sqrt(b * b * cos(theta) * cos(theta) + a * a * sin(theta) * sin(theta));
            x = r * cos(theta);
            y = r * sin(theta);

            float ellipseRand = (float)(generator2.eval(i * sf, (height / 2.0 + j) * sf, tf * x, tf * y));
            if (ellipseRand > 0) {
                float circ = rez;
                if (ellipseRand < 0.2) {
                    circ = map(ellipseRand, 0, 0.2, 0, rez);
                }
                circle(i, height / 2.0 + j, circ);
            }

            drawEllipsePath(width * 0.25, height * 0.925);

            //eight
            float beta = theta + PI / 2;
            if (beta > TWO_PI) beta -= TWO_PI;
            if (beta < PI) beta = map(beta, 0, PI, -PI / 4, PI / 4);
            else beta = map(beta, PI, TWO_PI, 3 * PI / 4, 5 * PI / 4);
            r = sqrt(a * a * abs(cos(2 * beta)));
            x = r * cos(theta);
            y = r * sin(theta);

            float eightRand = (float)(generator2.eval((width / 2.0 + i) * sf, (height / 2.0 + j) * sf, tf * x , tf * y));
            if (eightRand > 0) {
                float circ = rez;
                if (eightRand < 0.2) {
                    circ = map(eightRand, 0, 0.2, 0, rez);
                }
                circle(width / 2.0 + i, height / 2.0 + j, circ);
            }

            drawEightPath(width - width * 0.25, height * 0.925);
        }
    }

    if (recording) {
        saveFrame("output/frame-####.png");
        if (frameCount == loopFrames) {
            noLoop();
        }
    }
}