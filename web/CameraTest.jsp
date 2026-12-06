<!DOCTYPE html>

<html>
<head>

<title>Test Camera Scanner</title>

<script src="https://unpkg.com/html5-qrcode"></script>

<style>

body{
font-family:Arial;
text-align:center;
margin-top:50px;
}

#reader{
width:400px;
margin:auto;
}

input{
padding:10px;
font-size:18px;
width:250px;
text-align:center;
}

</style>

</head>

<body>

<h2>Camera Barcode / QR Scanner Test</h2>

<div id="reader"></div>

<br>

<input type="text" id="result" placeholder="Scanned value appears here">

<script>

function onScanSuccess(decodedText, decodedResult){

document.getElementById("result").value = decodedText;

alert("Scanned: " + decodedText);

}

function onScanFailure(error){
}

let scanner = new Html5QrcodeScanner(
"reader",
{ fps:10, qrbox:250 }
);

scanner.render(onScanSuccess, onScanFailure);

</script>

</body>
</html>
