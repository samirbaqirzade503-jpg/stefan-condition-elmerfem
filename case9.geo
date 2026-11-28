//+
SetFactory("OpenCASCADE");
//+
Point(1) = {-5, -5, 0, 0.5};
//+
Point(2) = {-5, 5, 0, 0.5};
//+
Point(3) = {5, 5, 0, 0.5};
//+
Point(4) = {5, -5, 0, 0.5};
//+
Point(5) = {0, 0, 0, 0.02};
//+
Point(6) = {0.564242, 0, 0, 0.02};
//+
Point(7) = {0, 0.564242, 0, 0.02};
//+
Point(8) = {-0.564242, 0, 0, 0.02};
//+
Point(9) = {0, -0.564242, 0, 0.02};
//+
Circle(1) = {7, 5, 6};
//+
Circle(2) = {6, 5, 9};
//+
Circle(3) = {9, 5, 8};
//+
Circle(4) = {8, 5, 7};
//+
Line(5) = {1, 4};
//+
Line(6) = {4, 3};
//+
Line(7) = {3, 2};
//+
Line(8) = {2, 1};
//+
Curve Loop(1) = {8, 5, 6, 7};
//+
Surface(1) = {1};
//+
Curve Loop(3) = {3, 4, 1, 2};
//+
Surface(2) = {3};

BooleanFragments { Surface{1}; Delete; } { Surface{2}; Delete; }

