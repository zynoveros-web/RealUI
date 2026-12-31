(function(){
 const name=document.getElementById('deviceName'),meta=document.getElementById('deviceMeta'),report=document.getElementById('report');
 async function refresh(){
  if(!window.ksu||typeof window.ksu.exec!=='function'){
   name.textContent='RealUI WebUI';meta.textContent='KernelSU bridge not detected';
   report.textContent='Open this page from KernelSU Manager module WebUI. This browser preview cannot read Android system properties.';
   return;
  }
  try{
   const output=await window.ksu.exec("getprop ro.product.model; echo '---'; getprop ro.product.device; echo '---'; getprop ro.build.version.release; echo '---'; uname -r");
   const lines=String(output).split('---').map(x=>x.trim());
   name.textContent=lines[0]||'Android device';
   meta.textContent='Android '+(lines[2]||'unknown')+' · Kernel '+(lines[3]||'unknown');
   report.textContent='Model: '+(lines[0]||'unknown')+'\nDevice: '+(lines[1]||'unknown')+'\nAndroid: '+(lines[2]||'unknown')+'\nKernel: '+(lines[3]||'unknown')+'\n\nRead-only diagnostics. No settings changed.';
  }catch(e){report.textContent='Unable to read device information: '+String(e);}
 }
 document.getElementById('refresh').addEventListener('click',refresh);refresh();
})();
