<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Chat con php</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" type="text/css" media="screen" href="../css/estilos.css" />
    <script type="text/javascript">
    function ajax(){
    var req= new XMLHttpRequest();

    req.onreadystatechange = function(){
    if(req.readyState == 4 && req.status == 200) {
        document.getElementById('Foro').innerHTML = req.responseText;
        }
    }

    req.open(`GET`, 'chat.php', true);
    req.send();
    }

        //Con esta linea se refresca la pagina

    setInterval(function(){ajax();}, 1000);
</script>
</head>
<body onload="ajax()">
    <div class="container-fluid">
        <div class="col-12">
                <div id="CajaC">
                        <div id="Foro">
                        </div>
                </div>
                <form method="POST" action="index.php">
                    <input type="text" name="nombre" placeholder="Ingresa tu nombre">
                    <textarea name="mensaje" placeholder="Ingresa tu comentario"></textarea>
                    <input type="Submit" name="enviar" value="Enviar">
                </form>
        </div>
    <?php
    include "db.php";

            if (isset($_POST['enviar'])) {
            $nombre= $_POST['nombre'];
            $Mensaje= $_POST['mensaje'];
            
            $subida="Insert into chat (`NombreUs`, `Comentario`, `Fecha`) values ('$nombre','$Mensaje', NOW())";
            $ejecuta2= $conexion->query($subida);

           // if ($ejecuta2) {
               // echo "<embed loop='false' src='sonidito.mp3' hiddens='true' autoplay='true'>"
             // require ('index.php');
           // }
        }
    ?>

    </div>
</body>
</html>
