(function(){
var nav=document.getElementById('nav'),root=document.documentElement;
document.getElementById('menu-btn').onclick=function(){nav.classList.toggle('show')};
try{var t=localStorage.getItem('theme');if(t)root.dataset.theme=t}catch(e){}
document.getElementById('theme-btn').onclick=function(){
 var dark=root.dataset.theme?root.dataset.theme==='dark':matchMedia('(prefers-color-scheme:dark)').matches;
 root.dataset.theme=dark?'light':'dark';try{localStorage.setItem('theme',root.dataset.theme)}catch(e){}};
})();