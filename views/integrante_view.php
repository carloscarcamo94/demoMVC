<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Integrantes</title>
    <!-- Agregamos Bootstrap para mejor visualización -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container">
        <h3 class="my-2">Integrantes de Programación IV</h3>
        <?php
            /**
             * Capa de la vista, area que interactua con el cliente (usuario final)
             * @version 092024
             * @author Ing. Rodrigo Ortiz, MIR
             */

            // Creamos una variable tabla y la inicializamos con las etiquetas de apertura de la tabla y creamos la primera fila
            $tabla = "<table class='table table-success table-striped mt-3'><tr><th></th><th>Código</th><th>Integrante</th><th>Carnet</th></tr>";

            foreach($datos as $dato) // Recorremos cada elemento del array asociativo y generamos un nuevo objeto $dato
            {
                // Por cada elemento (llave, valor) del arreglo creamos una nueva fila de la tabla
                $tabla .= "<tr><td><img src='assets/profile/".$dato['imagen']."' alt='Profile' onerror='this.src=\"assets/profile/dead_emoji.png\"'></td><td>" .$dato['id_estudiante']. "</td><td>" . $dato['nombre']. "</td><td>" . $dato['carnet'] . "</td></tr>";
            }

            // Cerramos las etiquetas de la tabla
            $tabla .= "</table>";

            // Generamos el html por medio del echo
            echo $tabla;
        ?>
	</div>
</body>
</html>