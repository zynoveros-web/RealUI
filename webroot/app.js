(function(){
 const name=document.getElementById('deviceName'),meta=document.getElementById('deviceMeta'),report=document.getElementById('report'),caps=document.getElementById('capabilities');
 const esc=s=>String(s||'unknown').replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
 function setCap(label,value){const el=Array.from(caps.querySelectorAll('.cap-row')).find(x=>x.firstElementChild.textContent===label);if(el){const b=el.querySelector('b');b.textContent=value;b.className=value==='Present'||value==='Detected'?'good':value==='Not detected'?'warn':'unknown';}}
 function refresh(){
  if(!window.ksu||typeof window.ksu.exec!=='function'){name.textContent='RealUI WebUI preview';meta.textContent='KernelSU bridge not detected';report.textContent='Open this page from the RealUI module in KernelSU Manager. A normal browser cannot inspect Android system properties.';return;}
  try{
   const cmd="sh /data/adb/modules/realui/core/device-detect.sh; echo; sh /data/adb/modules/realui/core/capabilities.sh";
   const output=window.ksu.exec(cmd),raw=String(output||''),lines=raw.split(/\r?\n/);
   const modelLine=lines.find(x=>x.indexOf('Model:')===0)||'',androidLine=lines.find(x=>x.indexOf('Android release:')===0)||'';
   name.textContent=modelLine.replace(/^Model:\s*/,'')||'Android device';
   meta.textContent=androidLine+' · RealUI 0.2.0';
   report.textContent=raw||'No diagnostic output returned.';
   setCap('KernelSU bridge',raw.indexOf('KERNELSU=detected')>=0?'Detected':'Not detected');
   setCap('CPU interfaces',raw.indexOf('CPU_SYSFS=present')>=0?'Present':'Not detected');
   setCap('Power interfaces',raw.indexOf('POWER_SUPPLY_SYSFS=present')>=0?'Present':'Not detected');
   setCap('Network interfaces',raw.indexOf('NETWORK_SYSFS=present')>=0?'Present':'Not detected');
  }catch(e){name.textContent='Scan failed';meta.textContent='KernelSU command error';report.textContent=String(e);}
 }
 document.getElementById('refresh').addEventListener('click',refresh);refresh();
})();