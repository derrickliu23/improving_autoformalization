# Notes (working file)

## Keywords extracted from the sample problems
triangle, isosceles, equilateral, right-angled, acute, obtuse, scalene, quadrilateral, trapezium, convex hexagon/pentagon,
regular n-gon, cyclic polygon, segment, point between (Sbtw/Wbtw), midpoint, ratio/division of a segment (BD = 3 DC),
line through two points, intersection of lines, concurrent lines, parallel, perpendicular, foot of perpendicular, altitude,
median, internal angle bisector, reflection in a line, angle (unoriented, degrees -> radians), 120 deg / 90 deg, circle,
centre, circumcircle/circumcentre/circumradius, incircle/incentre/inradius, excircle/exradii, orthocentre, centroid,
tangent (line-circle, circle-circle external/internal), touch points, equal circles, point on circle, cospherical/concyclic,
diameter, chord, side lengths a,b,c, area (of polygon/triangle), perimeter, integer-sided, counting (ncard),
lines in the plane with intersection counts, subsets of Fin n / arithmetic progression of angles, same side / opposite side
of a line, "if and only if equilateral", ratios of sides 5:10:13, find all values (answer sets).

## Mathlib locations verified
- Geometry/Euclidean/{Basic,Angle/Unoriented/{Basic,Affine,RightAngle},Angle/Oriented/{Basic,Affine,Rotation,RightAngle},Angle/Sphere,
  Sphere/{Basic,Tangent,Power,Ptolemy,SecondInter},Triangle,Circumcenter,Incenter,Altitude,MongePoint,Projection,PerpBisector,
  SignedDist,Simplex,Inversion/*}
- Analysis/Convex/{Between,Side,Segment,Hull,Independent}
- LinearAlgebra/AffineSpace/{Defs,AffineSubspace/*,Independent,FiniteDimensional,Combination,Midpoint}
- Analysis/Normed/Affine/Simplex (Equilateral, Scalene, Regular)
- Topology/MetricSpace/{Congruence,Similarity}
- Analysis/InnerProductSpace/{PiL2,TwoDim}, MeasureTheory/Measure/Haar/OfBasis (volume on inner product spaces)
- No angle-bisector, polygon, area-of-triangle, nine-point-circle definitions exist in Mathlib: must be encoded by hand.
