<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Camera Test</title>
</head>
<body>
<h3>Camera Test</h3>
<video id="video" width="400" height="300" autoplay></video>

<script>
navigator.mediaDevices.getUserMedia({ video: true })
.then(stream => { 
    document.getElementById('video').srcObject = stream; 
})
.catch(err => { 
    alert("Camera access error: " + err); 
});
</script>
</body>
</html>