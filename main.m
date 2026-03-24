
close all;
clear all;
clc;  
tiny = 1e-8;
%%% Underwater White Balance %%%

%% Load the image and split channels. 

rgbImage=double(imread('a10.jpg'))/255;
figure;imshow(rgbImage)
%dehaze = imreducehaze(rgbImage);
%figure;imshow(dehaze);title("Inbuilt");

%%SSR
sigma = 20;
SSR = zeros(size(rgbImage));

for c = 1:3
    SSR(:,:,c) = log(rgbImage(:,:,c) + tiny) - ...
                 log(imgaussfilt(rgbImage(:,:,c), sigma) + tiny);
end

SSR = mat2gray(SSR);

figure; imshow(SSR); title('SSR Output');
imwrite(SSR,'SSR Output.png');
 
lap = pyramiddec(SSR,2);
figure;imshow(mat2gray(lap{1}));
imwrite(lap{1},'lap1 Output.png');
figure;imshow(lap{2});
imwrite(lap{2},'lap2 Output.png');
%% Gamma Correction
Igamma = imadjust(lap{2},[],[],1);
figure('name', 'Gamma Correction');
imshow(Igamma)
imwrite(Igamma,'Gamma Output.jpg');

%% image sharpening
sigma = 0.3;
Igauss = lap{1};
N = 5;
for iter=1: N
   Igauss =  imgaussfilt(Igauss,sigma);
   Igauss = min(lap{1}, Igauss);
end

gain = 0.1; 
Norm = (lap{1}-gain*Igauss);
%Norm
for n = 1:3
   Norm(:,:,n) = histeq(Norm(:,:,n)); 
end
Isharp = (lap{1} + Norm)/2;

 figure('name', 'image sharpening');
 imshow(Isharp)
imwrite(Isharp,'Sharp Output.jpg');


Igamma_resized = imresize(Igamma, size(Isharp(:,:,1)));

%% weight - WLE metrix
% Compute WLE weights from grayscale versions
E1 = WLE(double(rgb2gray(Igamma_resized)));
E2 = WLE(double(rgb2gray(Isharp)));
% Normalize weights
W1 = E1 ./ (E1 + E2 + eps);
W2 = E2 ./ (E1 + E2 + eps);
figure;imshow(W1);
imwrite(W1,'W1 Output.jpg');
figure;imshow(W2);
imwrite(W2,'W2 Output.jpg');

%% fusion
en_detail = W2.*Isharp;
en_base = W1.*Igamma_resized;
R = en_detail + en_base; 
figure('name', 'Fusion');
imshow(R);
imwrite(R,'FINALA10.jpg');

