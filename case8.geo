//+
SetFactory("OpenCASCADE");
//+
Point(1) = {-5, -5, 0, 0.4};
//+
Point(2) = {-5, 5, 0, 0.4};
//+
Point(3) = {5, 5, 0, 0.4};
//+
Point(4) = {5, -5, 0, 0.4};
//+
Point(5) = {-0.5, -0.5, 0, 0.01};
//+
Point(6) = {-0.5, 0.5, 0, 0.01};
//+
Point(7) = {0.5, 0.5, 0, 0.01};
//+
Point(8) = {0.5, -0.5, 0, 0.01};
//+
Line(1) = {1, 4};
//+
Line(2) = {4, 3};
//+
Line(3) = {3, 2};
//+
Line(4) = {2, 1};
//+
Line(5) = {5, 8};
//+
Line(6) = {8, 7};
//+
Line(7) = {7, 6};
//+
Line(8) = {6, 5};
//+
Curve Loop(1) = {8, 5, 6, 7};
//+
Surface(1) = {1};
//+
Curve Loop(3) = {4, 1, 2, 3};
//+
Curve Loop(4) = {4, 1, 2, 3};
//+
Surface(2) = {4};

BooleanFragments { Surface{1}; Delete; } { Surface{2}; Delete; }