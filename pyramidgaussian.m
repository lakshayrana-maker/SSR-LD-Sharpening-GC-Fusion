function filter = pyramidgaussian(a, sizeFilter)
filterCol = zeros(sizeFilter, 1);
filterCol(1:end) = [1/4-a/2; 1/4; a; 1/4; 1/4-a/2];
filterRow = filterCol';
filter = filterCol*filterRow;