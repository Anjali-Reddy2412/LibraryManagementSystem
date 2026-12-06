<!DOCTYPE html>

<html>
<head>

<title>Barcode Scanner Test</title>

<script src="https://cdnjs.cloudflare.com/ajax/libs/quagga/0.12.1/quagga.min.js"></script>

<style>

body{
font-family:Arial;
text-align:center;
margin-top:40px;
}

#scanner{
width:420px;
height:300px;
margin:auto;
border:3px solid #0B3C5D;
}

input{
margin-top:20px;
padding:10px;
font-size:18px;
width:260px;
text-align:center;
}

</style>

</head>

<body>

<h2>Barcode Scanner Test</h2>

<div id="scanner"></div>

<br>

<input type="text" id="result" placeholder="Scanned Barcode Value">

<script>

document.addEventListener("DOMContentLoaded", function () {

Quagga.init({
    inputStream: {
        type: "LiveStream",
        target: document.querySelector('#scanner'),
        constraints: {
            width: 480,
            height: 320,
            facingMode: "environment"
        }
    },
    decoder: {
        readers: ["code_128_reader"]
    }

}, function(err) {

    if (err) {
        console.log(err);
        alert("Camera initialization failed");
        return;
    }

    Quagga.start();

});

Quagga.onDetected(function(data) {

    var code = data.codeResult.code;

    document.getElementById("result").value = code;

    alert("Scanned: " + code);

});

});

</script>

</body>
</html>
