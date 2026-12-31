(function(){
 const name=document.getElementById('deviceName'),meta=document.getElementById('deviceMeta'),report=document.getElementById('report');
 function refresh(){
  if(!window.ksu||typeof window.ksu.exec!=='function'){
   name.textContent='RealUI WebUI';meta.textContent='KernelSU bridge not detected';
   report.textContent='Open this page from KernelSU Manager module WebUI. A normal browser preview cannot read Android system properties.';
   return;
  }
  try{
   const output=window.ksu.exec("printf '%s\\n' \"$(getprop ro.product.model)\" \"$(getprop ro.product.device)\" \"$(getprop ro.build.version.release)\" \"$(uname -r)\"");
   const lines=String(output).split(/\\r?\\n/);
   name.textContent=lines[0]||'Android device';
   meta.textContent='Android '+(lines[2]||'unknown')+' · Kernel '+(lines[3]||'unknown');
   report.textContent='Model: '+(lines[0]||'unknown')+'\\nDevice: '+(lines[1]||'unknown')+'\\nAndroid: '+(lines[2]||'unknown')+'\\nKernel: '+(lines[3]||'unknown')+'\\n\\nRead-only diagnostics. No settings changed.';
  }catch(e){report.textContent='Unable to read device information: '+String(e);}
 }
 document.getElementById('refresh').addEventListener('click',refresh);refresh();
})();
