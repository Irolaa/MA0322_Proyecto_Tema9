% Script Principal para el Tema 9: Convolucion Matricial
clear; close all; clc;

% 1. Cargar la imagen (Asegurate que la imagen facilitada este en tu carpeta)
% Use imread y conviertala a double para las operaciones matematicas
try
    % Asumiendo que la imagen facilitada se llama 'imagen_test.png'
    imagen_color = imread('image_test.png');

    % Para simplificar el inicio, trabajaremos con la escala de grises
    imagen_gris = rgb2gray(imagen_color); % Convierte a escala de grises
    imagen_double = double(imagen_gris) / 255; % Normalizar a [0, 1]

    disp('Imagen cargada y convertida a escala de grises y double.');
catch
    disp('ERROR: No se pudo cargar la imagen. Asegurese de que "imagen_test.png" exista.');
    return;
end

% 2. Definir un Kernel de prueba (Debera implementar los de la Ref. [3])
% Ejemplo: Kernel de Deteccion de Bordes (Laplaciano)
kernel_bordes = [
    -1, -1, -1;
    -1, 8, -1;
    -1, -1, -1
];
disp('Kernel de bordes definido.');

% 3. Aplicar la convolucion
imagen_bordes = convolucion(imagen_double, kernel_bordes);
disp('Convolucion completada.');

% 4. Post-procesamiento (Normalizar y convertir a uint8 para mostrar)
% El resultado de la convolucion puede tener valores negativos o mayores a 1.
imagen_bordes_normalizada = (imagen_bordes - min(imagen_bordes(:))) / (max(imagen_bordes(:)) - min(imagen_bordes(:)));

% 5. Mostrar y guardar el resultado
figure;
subplot(1, 2, 1); imshow(imagen_gris); title('Imagen Original');
subplot(1, 2, 2); imshow(imagen_bordes_normalizada); title('Imagen Filtrada (Bordes)');

% Guardar la imagen filtrada
imwrite(imagen_bordes_normalizada, 'resultado_bordes.png');
disp('Resultado guardado como "resultado_bordes.png".');
