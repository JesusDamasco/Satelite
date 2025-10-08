<?php
   include "db.php";

    
   if (isset($_POST['enviar'])) {
    $nombre= $_POST['nombre'];
    $Mensaje= $_POST['mensaje'];
    
    $subida="Insert into chat (`NombreUs`, `Comentario`, `Fecha`) values ('$nombre','$Mensaje', NOW())";
    $ejecuta2= $conexion->query($subida);


   $consulta="SELECT * FROM chat ORDER BY Fecha DESC";
   $ejecuta= $conexion->query($consulta);
                     
  while ($fila = $ejecuta->fetch_array()) { ?>
    <div id="DatosC">
        <p class="Nombre"><?php echo $fila['NombreUs'] ?> :</p>
        <p class="Comentario"><?php echo $fila['Comentario'] ?></p>
        <br>
        <p class="Fecha"><?php echo $fila['Fecha'] ?></p>
    </div>
    <?php } ?>