<!DOCTYPE html>
<html>

<head>
    <meta charset='utf-8'>
    <meta http-equiv='X-UA-Compatible' content='IE=edge'>
    <title>Page Title</title>
    <meta name='viewport' content='width=device-width, initial-scale=1'>
    <link rel='stylesheet' type='text/css' media='screen' href='main.css'>
    <script src='main.js'></script>
    <style>
        /* Galeria */
        body {
            font-family: Arial, sans-serif;
            background-color: #3a3434;
            color: #fff;
            margin: 0;
            padding: 0;
        }



        header {
            background-color: #222;
            padding: 20px;
            text-align: center;
        }

        header h1 {
            margin: 0;
            font-size: 2rem;
            color: rgb(20, 160, 153);
        }

        .galeria-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            padding: 20px;
            gap: 20px;
        }

        .galeria-box {
            width: 300px;
            height: 200px;
            overflow: hidden;
            border-radius: 10px;
            position: relative;
            cursor: pointer;
        }

        .galeria-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .galeria-box2 {
            height: 100px;
        }

        .galeria-box:hover img {
            transform: scale(1.1);
        }

        .btn-voltar {
            display: block;
            width: 150px;
            margin: 20px auto;
            text-align: center;
            padding: 10px;
            background-color: #555;
            border: none;
            border-radius: 5px;
            color: #fff;
            cursor: pointer;
            text-decoration: none;
        }

        .btn-voltar:hover {
            background-color: #777;
        }


        .carossel {
            margin: 100px auto;
            width: 100%;
            overflow: auto;
            display: flex;
        }

        .grupo {
            display: flex;
            align-items: center;
            justify-content: center;
            animation: spin 8s linear infinite;
            gap: 1em;
            padding-right: 1em;
        }

        .card {
            flex: 0 0 7em;
            height: 12em;
            padding: 1em;
            border-radius: .2em;
            align-content: center;
            text-align: center;
        }

        img {
            object-fit: cover;
            width: 200px;
            border-radius: 18px;
            height: 200px;
        }

        .img-gla {
            border-radius: 10px;
        }

        video {
            width: 100%;
            height: 500px;
            box-shadow: 4px 4px 6rex #fff;
        }

        galeria-video-box {
            display: flex;
            align-items: center;
            justify-content: center ;
        }

        ::-webkit-scrollbar {
            display: none;
        }

        @keyframes spin {
            fom {
                translate: 0;
            }

            to {
                translate: -100%;
            }
        }
    </style>

</head>

<body>

    <header>
        <h1>Galeria</h1>
    </header>

    <section>
        <div class="galeria-container">
            <div class="galeria-box">
                <img class="img-gla" src="Pider natal.jpg" alt="Imagem 1">
            </div>
            <div class="galeria-box">
                <img class="img-gla" src="Snow.jpg" alt="Imagem 2">
            </div>
            <div class="galeria-box">
                <img class="img-gla" src="POrshe.jpg" alt="Imagem 3">
            </div>
            <div class="galeria-box">
                <img class="img-gla" src="HARD.jpg" alt="Imagem 5">
            </div>
            <div class="galeria-box">
                <img class="img-gla" src="qualquer.jpg" alt="Imagem 7">
            </div>
            <div class="galeria-box">
                <img class="img-gla" src="Focus.jpg" alt="Imagem 8">
            </div>
            <div class="galeria-box">
                <img class="img-gla" src="1.jpg" alt="Imagem 9">
            </div>
            <div class="galeria-box">
                <img class="img-gla" src="car.jpg" alt="Imagem 10">
            </div>
            <div class="galeria-box">
                <img class="img-gla" src="cr7.jpg" alt="Imagem 11">
            </div>
        </div>
    </section>

    <section style="padding: 4rem; display: flex; align-items: center; justify-content: center;">
        <div class="galeria-video-box">
            <video autoplay loop muted src="50cent In Da Club.mp4"></video>
        </div>
    </section>

    <!-- carossel -->
    <section>
        <div class="carossel">
            <div class="grupo">
                <div class="card"><img src="bat.jpg" alt=""></div>
                <div class="card"><img src="BERN.jpg" alt=""></div>
                <div class="card"><img src="BERTc.jpg" alt=""></div>
                <div class="card"><img src="ferrari.jpg" alt=""></div>
                <div class="card"><img src="Focus.jpg" alt=""></div>
                <div class="card"><img src="test.png" alt=""></div>
            </div>
            <div aria-hidden class="grupo">
                <div class="card"><img src="1.jpg" alt=""></div>
                <div class="card"><img src="car.jpg" alt=""></div>
                <div class="card"><img src="cr7.jpg" alt=""></div>
                <div class="card"><img src="fundo1.jpg" alt=""></div>
                <div class="card"><img src="p3.png" alt=""></div>
                <div class="card"><img src="ferrari.jpg" alt=""></div>
            </div>
        </div>
    </section>
</body>

</html>