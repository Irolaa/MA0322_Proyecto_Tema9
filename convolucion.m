function [imagen_filtrada] = convolucion(imagen_original, kernel)
    % Funcion para aplicar la operacion de convolucion a una imagen.
    %
    % Entradas:
    %   imagen_original: Matriz (o capas de matrices) que representa la imagen.
    %   kernel: Matriz de filtro (kernel) para la convolucion.
    %
    % Salida:
    %   imagen_filtrada: Matriz con la imagen despues de aplicar el filtro.

    % NOTA: En OCTAVE, la funcion 'conv2' ya realiza la convolucion 2D.
    % La tarea del proyecto es IMPLEMENTAR el ALGORITMO, no usar la funcion
    % predefinida, para demostrar la comprension del Algebra Lineal detras.

    [alto_img, ancho_img] = size(imagen_original);
    [alto_k, ancho_k] = size(kernel);

    % Calculo del padding necesario para que la imagen de salida tenga el mismo tamano
    pad_h = floor(alto_k / 2);
    pad_w = floor(ancho_k / 2);

    % Aplicar padding a la imagen original (relleno de ceros)
    % Usamos 'padarray' si esta disponible o lo implementamos manualmente
    imagen_padded = zeros(alto_img + 2*pad_h, ancho_img + 2*pad_w);
    imagen_padded(pad_h + 1 : alto_img + pad_h, pad_w + 1 : ancho_img + pad_w) = imagen_original;

    % Inicializar la imagen de salida
    imagen_filtrada = zeros(alto_img, ancho_img);

    % Bucle principal de convolucion
    for i = 1:alto_img
        for j = 1:ancho_img
            % Extraer la ventana (vecindario) del tamano del kernel
            ventana = imagen_padded(i : i + alto_k - 1, j : j + ancho_k - 1);

            % Multiplicacion elemento a elemento (producto de Hadamard) y suma
            valor_pixel = sum(sum(ventana .* kernel));

            % Asignar el nuevo valor al pixel
            imagen_filtrada(i, j) = valor_pixel;
        end
    end

    % La convolucion a menudo produce valores fuera del rango [0, 255] o [0, 1].
    % Es necesario normalizar o acortar los valores si la imagen es de enteros.
    % Esto se hara en el script principal.

end
