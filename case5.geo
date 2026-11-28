// Use OpenCASCADE kernel for 2D geometry
SetFactory("OpenCASCADE");

// Parameters
w = 1.0;          // Width of rectangles (X: -0.5 to 0.5)
h1 = 1.0;         // Bottom rectangle height
h2 = 1.2;         // Top rectangle height
lc = 0.1;         // Coarse mesh size
lc_fine = 0.009;  // Fine mesh size at interface

// Create 2D Rectangles (X, Y, Z, DX, DY)
Rectangle(1) = {-w/2, 0,  0, w, h1};
Rectangle(2) = {-w/2, h1, 0, w, h2};

// Fragment surfaces to share the internal boundary seamlessly
BooleanFragments { Surface{1}; Delete; }{ Surface{2}; Delete; }

// Assign Physical Surfaces for BCs / Materials
Physical Surface("Bottom_Surface") = {1};
Physical Surface("Top_Surface") = {2};

// --- Field Setup for 2D (y-axis plane) ---

// 1. Calculate absolute vertical distance from y = h1
Field[1] = MathEval;
Field[1].F = Sprintf("Fabs(y - %g)", h1);

// 2. Map distance to element size
Field[2] = Threshold;
Field[2].InField = 1;
Field[2].SizeMin = lc_fine;
Field[2].SizeMax = lc;
Field[2].DistMin = 0.05;
Field[2].DistMax = 0.3;

// 3. Set background mesh size
Background Field = 2;

// Fallbacks
Mesh.MeshSizeMin = lc_fine;
Mesh.MeshSizeMax = lc;
Mesh.MeshSizeFromPoints = 0;
Mesh.MeshSizeFromCurvature = 0;