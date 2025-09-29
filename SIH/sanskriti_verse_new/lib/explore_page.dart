onTap: () {
showDialog(
context: context,
builder: (context) {
return AlertDialog(
title: const Text("Choose View Mode"),
content: const Text("How would you like to view this model?"),
actions: [
TextButton(
onPressed: () {
Navigator.pop(context);
Navigator.push(
context,
MaterialPageRoute(
builder: (context) => ARViewPage(modelPath: item["model"]!),
),
);
},
child: const Text("AR View"),
),
TextButton(
onPressed: () {
Navigator.pop(context);
Navigator.push(
context,
MaterialPageRoute(
builder: (context) => VRViewPage(modelPath: item["model"]!),
),
);
},
child: const Text("VR View"),
),
],
);
},
);
},
