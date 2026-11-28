//+
SetFactory("OpenCASCADE");
//+
Point(1) = {0, 0, 0, 0.1};
//+
Point(2) = {0.5, 0, 0, 0.1};
//+
Point(3) = {0.5, 0.1, 0, 0.1};
//+
Point(4) = {0, 0.1, 0, 0.1};
//+
Point(5) = {0, 4.9, 0, 0.1};
//+
Point(6) = {0.5, 4.9, 0, 0.1};
//+
Point(7) = {0.5, 5, 0, 0.1};
//+
Point(8) = {0, 5, 0, 0.1};
//+
Line(1) = {1, 2};
//+
Line(2) = {2, 3};
//+
Line(3) = {3, 4};
//+
Line(4) = {4, 1};
//+
Line(5) = {3, 6};
//+
Line(6) = {6, 5};
//+
Line(7) = {5, 4};
//+
Line(8) = {6, 7};
//+
Line(9) = {7, 8};
//+
Line(10) = {8, 5};
//+
Curve Loop(1) = {1, 2, 3, 4};
//+
Surface(1) = {1};
//+
Curve Loop(3) = {3, -7, -6, -5};
//+
Surface(2) = {3};
//+
Curve Loop(5) = {6, -10, -9, -8};
//+
Surface(3) = {5};

// Revolve the 3 surfaces 360 degrees (2*Pi radians) around the Y-axis
Extrude {{0, 1, 0}, {0, 0, 0}, 2*Pi} {
  Surface{1, 2, 3};
}
