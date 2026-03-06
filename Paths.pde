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

float pathSteps = 20;
float eightPathSteps = 30;
float maxNoise = 5;

float maxDiff = TWO_PI / 4;

public void setup() {
    size(1080, 1080);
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

void drawCirc(float x, float y, float rad, float diff) {
    for (int col = 0; col < 3; col++) {
        fill(col == 0 ? 255 : 0, col == 1 ? 255 : 0, col == 2 ? 255 : 0);
        float noiseX = maxNoise * map(diff, 0, maxDiff, 1.0, 0.0) * (float)(generator2.eval((col + 1) * 50 + x * sf * 4, y * sf * 4, tf * cos(theta), 5 * tf * sin(theta)));
        float noiseY = maxNoise * map(diff, 0, maxDiff, 1.0, 0.0) * (float)(generator2.eval(x * sf * 4, (col + 1) * 50 + y * sf * 4, tf * cos(theta), 5 * tf * sin(theta)));
        circle(x + noiseX, y + noiseY, rad);
    }
    fill(255);
}

void drawCircPath(float x, float y) {
    for (float beta = 0; beta < TWO_PI; beta += TWO_PI / pathSteps) {
        float diff = abs(theta - beta);
        if (diff > PI) {
            diff = TWO_PI - diff;
        }
        float noise = 0;
        float r = margin * width * a / 4.0;
        if (diff < maxDiff) {
            float xx = x + r * cos(beta);
            float yy = y + r * sin(beta);
            float rad = map(diff, 0.0, maxDiff, rez, 0.0);
            drawCirc(xx, yy, rad, diff);
        }
    }
}

void drawSquarePath(float x, float y) {
    for (float beta = 0; beta < TWO_PI; beta += TWO_PI / pathSteps) {
        float diff = abs(theta - beta);
        if (diff > PI) {
            diff = TWO_PI - diff;
        }
        float noise = 0;
        float r = 500 * margin * (a / (abs(cos(beta) - sin(beta)) + abs(cos(beta) + sin(beta))));
        if (diff < maxDiff) {
            float xx = x + r * cos(beta);
            float yy = y + r * sin(beta);
            float rad = map(diff, 0.0, maxDiff, rez, 0.0);
            drawCirc(xx, yy, rad, diff);
        }
    }
}

void drawEllipsePath(float x, float y) {
    for (float beta = 0; beta < TWO_PI; beta += TWO_PI / pathSteps) {
        float diff = abs(theta - beta);
        if (diff > PI) {
            diff = TWO_PI - diff;
        }
        float noise = 0;
        float r = 500 * margin * (a * b * 1.5 / sqrt(b * b * 1.5 * 1.5 * cos(beta) * cos(beta) + a * a * sin(beta) * sin(beta)));
        if (diff < maxDiff) {
            float xx = x + r * cos(beta);
            float yy = y + r * sin(beta);
            float rad = map(diff, 0.0, maxDiff, rez, 0.0);
            drawCirc(xx, yy, rad, diff);
        }
    }
}

void drawEightPath(float x, float y) {
    for (float beta = 0; beta < TWO_PI; beta += TWO_PI / eightPathSteps) {
        float diff = abs(theta - beta);

        boolean inverse = false;
        if (beta > PI / 2 && beta < 3 * PI / 2) inverse = true;

        if (diff > PI) {
            diff = TWO_PI - diff;
        }
        float noise = 0;
        float r = 500 * margin * a * abs(cos(beta));
        if (diff < maxDiff) {
            float xx = x + r * cos(beta);
            float yy = y + r * sin(beta);
            if (inverse) yy = y - r * sin(beta);
            float rad = map(diff, 0.0, maxDiff, rez, 0.0);
            drawCirc(xx, yy, rad, diff);
        }
    }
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

            drawCircPath(width * 0.25, height * 0.425);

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

            drawSquarePath(width - width * 0.25, height * 0.425);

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
            float beta = theta;
            boolean inverse = false;
            if (beta > PI / 2 && beta < 3 * PI / 2) inverse = true;
            r = a * abs(cos(beta));
            x = r * cos(theta);
            y = r * sin(theta);

            if (inverse) y *= -1;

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
