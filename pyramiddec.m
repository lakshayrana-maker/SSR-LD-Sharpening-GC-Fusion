function imgDec = pyramiddec(imgSrc, level)


[imgHeight, imgWidth, imgThickness] = size(imgSrc);


if(log2(imgHeight) ~= floor(log2(imgHeight)) || log2(imgWidth) ~= floor(log2(imgWidth)))
    error('error');
end

dimMin = min([imgHeight, imgWidth]);
maxLevel = log2(dimMin);
if(level > maxLevel)
    error('error');
end

imgSrc = im2double(imgSrc);

imgReduce = cell(level, 1);
imgDec = cell(level, 1);
imgReduce{1} = imgSrc;

for iLevel = 2:level
    % Preallocate with correct size using pyramidreduce
    reduced = [];
    expanded = [];
    
    for c = 1:imgThickness
        reduced(:,:,c) = pyramidreduce(imgReduce{iLevel-1}(:,:,c));
        expanded(:,:,c) = pyramidexpand(reduced(:,:,c));
    end
    
    imgReduce{iLevel} = reduced;
    imgDec{iLevel-1} = imgReduce{iLevel-1} - expanded; % RGB Laplacian
end


imgDec{iLevel} = imgReduce{iLevel}; 

end

