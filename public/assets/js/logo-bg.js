/* Logo Volbeat 3D (kaca putih gading) sebagai latar tetap di beranda: berputar pelan terus-menerus. */
import * as THREE from './vendor/three/three.module.js';
import {RoomEnvironment} from './vendor/three/jsm/RoomEnvironment.js';
const DATA={"w":1200,"h":485,"shapes":[[[225.5,100],[445,276.5],[695.5,482],[689,483.5],[596,483.5],[589,481.5],[361,293.5],[185,156.5],[181.5,152]],[[1159.5,1],[1189,1.5],[1117,8.5],[1047,19.5],[987,31.5],[906,51.5],[838,71.5],[780,90.5],[681,127.5],[577,173.5],[484,222.5],[424,259.5],[372.5,218],[396,204.5],[457,174.5],[545,136.5],[628,105.5],[673,90.5],[761,64.5],[857,40.5],[964,20.5],[1071,6.5]],[[29.5,176],[165,175.5],[256.5,247],[185,293.5]],[[308.5,254],[310,253.5],[360,293.5],[363.5,298],[320,328.5],[256,378.5],[197,428.5],[141,480.5],[1.5,480],[20,461.5],[61,425.5],[135,367.5],[222,307.5]],[[365.5,335],[369,335.5],[382,345.5],[548.5,479],[416,479.5],[300.5,384],[303,380.5]]]};
(function(){
  var host=document.getElementById('logoBg');if(!host)return;
  var reduce=matchMedia('(prefers-reduced-motion: reduce)').matches;
  var renderer;try{renderer=new THREE.WebGLRenderer({antialias:true,alpha:true,powerPreference:'high-performance'})}catch(e){return}
  renderer.setPixelRatio(Math.min(devicePixelRatio,1.5));
  renderer.toneMapping=THREE.NoToneMapping;
  host.appendChild(renderer.domElement);
  var scene=new THREE.Scene();
  scene.environment=new THREE.PMREMGenerator(renderer).fromScene(new RoomEnvironment(),0.04).texture;
  var camera=new THREE.PerspectiveCamera(32,1,10,60000);
  var key=new THREE.DirectionalLight(0xffffff,.85);key.position.set(-700,500,600);scene.add(key);var rim=new THREE.DirectionalLight(0xffeccc,.6);rim.position.set(700,-300,-400);scene.add(rim);
  scene.add(new THREE.HemisphereLight(0xfaf6ec,0x4a4438,.5));
  var mat=new THREE.MeshStandardMaterial({color:0xe3d8bb,roughness:.55,metalness:0,envMapIntensity:.12,polygonOffset:true,polygonOffsetFactor:1,polygonOffsetUnits:1});
  var lineMat=new THREE.LineBasicMaterial({color:0x2a2519,transparent:true,opacity:1});
  var group=new THREE.Group();
  DATA.shapes.forEach(function(pts){
    var s=new THREE.Shape(pts.map(function(p){return new THREE.Vector2(p[0]-DATA.w/2,-(p[1]-DATA.h/2))}));
    var g=new THREE.ExtrudeGeometry(s,{depth:70,bevelEnabled:true,bevelThickness:7,bevelSize:5,bevelSegments:4,curveSegments:1});
    g.translate(0,0,-35);group.add(new THREE.Mesh(g,mat));
    group.add(new THREE.LineSegments(new THREE.EdgesGeometry(g,28),lineMat));
  });
  scene.add(group);
  var sc=document.createElement('canvas');sc.width=sc.height=256;var cx=sc.getContext('2d'),gr=cx.createRadialGradient(128,128,0,128,128,128);
  gr.addColorStop(0,'rgba(60,50,35,.38)');gr.addColorStop(1,'rgba(60,50,35,0)');cx.fillStyle=gr;cx.fillRect(0,0,256,256);
  var shadow=new THREE.Mesh(new THREE.PlaneGeometry(DATA.w*1.1,DATA.h*.5),new THREE.MeshBasicMaterial({map:new THREE.CanvasTexture(sc),transparent:true,depthWrite:false}));
  shadow.rotation.x=-Math.PI/2;shadow.position.y=-DATA.h*.5-60;scene.add(shadow);
  function size(){
    var w=innerWidth,h=innerHeight;renderer.setSize(w,h);camera.aspect=w/h;camera.updateProjectionMatrix();
    // logo selebar ~27% layar (desktop) / ~50% (HP), tetap utuh saat berputar
    var fill=+host.dataset.fill||(w<700?.5:.27),wWorld=(DATA.w+140)/fill,hFov=2*Math.atan(Math.tan(THREE.MathUtils.degToRad(16))*camera.aspect);
    camera.position.set(0,0,Math.max(wWorld/2/Math.tan(hFov/2),(DATA.h*1.6)/2/Math.tan(THREE.MathUtils.degToRad(16))));
  }
  addEventListener('resize',size);size();
  var vis=true;document.addEventListener('visibilitychange',function(){vis=!document.hidden});
  var last=performance.now(),rot=0,fixed=new URLSearchParams(location.search).get('rot');if(fixed!==null)rot=+fixed;
  renderer.setAnimationLoop(function(now){
    var dt=Math.min((now-last)/1000,.1);last=now;if(!vis)return;
    if(!reduce&&fixed===null)rot+=dt*0.28;  // ~22 detik per putaran
    group.rotation.y=rot;group.rotation.x=-.12+Math.sin(rot*.7)*.05;
    renderer.render(scene,camera);
  });
  // setelah lewat hero, latar sedikit meredup agar konten tetap terbaca
  var foot=document.querySelector('.site-footer');
  function onScroll(){var p=Math.min(scrollY/(innerHeight*.8),1),f=1;if(foot){var t=foot.getBoundingClientRect().top;f=Math.max(0,Math.min(1,(t-innerHeight*.45)/(innerHeight*.45)))}host.style.opacity=((1-.35*p)*f).toFixed(3)}
  addEventListener('scroll',onScroll,{passive:true});onScroll();
  if(new URLSearchParams(location.search).has('dbg'))host.style.background='#8a8a8a';
  document.documentElement.classList.add('logo-bg-ready');
})();
