const editor=document.querySelector('#editor'),alertBox=document.querySelector('#alert'),form=document.querySelector('#form'),counter=document.querySelector('.counter'),areaWrap=document.querySelector('#area-wrap'),audio=document.querySelector('#siren');
let alertTimer, activeAlertId;
const strings={
 en:{interface:'PUBLIC WARNING INTERFACE',menuTitle:'EMERGENCY ALERT SYSTEM',close:'Close',authorizedAgency:'AUTHORIZED AGENCY',alertTitle:'Alert title',alertTitlePlaceholder:'e.g. Tornado warning',eventType:'Event type',recipients:'Recipients',allPlayers:'All players',selectedArea:'Selected area',area:'Area',message:'Message',messagePlaceholder:'Enter the alert message...',readAloud:'Read alert aloud',voiceLanguage:'Voice language',english:'English',german:'German',review:'Review details before transmission.',transmit:'TRANSMIT ALERT'},
 de:{interface:'ÖFFENTLICHE WARNMELDUNG',menuTitle:'NOTFALL-WARNSYSTEM',close:'Schließen',authorizedAgency:'BERECHTIGTE BEHÖRDE',alertTitle:'Titel der Warnung',alertTitlePlaceholder:'z. B. Tornadowarnung',eventType:'Warnungstyp',recipients:'Empfänger',allPlayers:'Alle Spieler',selectedArea:'Ausgewähltes Gebiet',area:'Gebiet',message:'Nachricht',messagePlaceholder:'Text der Warnmeldung eingeben...',readAloud:'Warnung vorlesen lassen',voiceLanguage:'Sprache der Sprachausgabe',english:'Englisch',german:'Deutsch',review:'Angaben vor dem Senden prüfen.',transmit:'WARNUNG SENDEN'}
};
const nui=(name,data={})=>fetch(`https://${GetParentResourceName()}/${name}`,{method:'POST',headers:{'Content-Type':'application/json; charset=UTF-8'},body:JSON.stringify(data)});
function fillSelect(select,items,value,label,fallback=[]){select.replaceChildren();let rows=Array.isArray(items)?items:(items&&typeof items==='object'?Object.values(items):[]);if(!rows.length)rows=fallback;for(const item of rows){const option=document.createElement('option');option.value=value(item);option.textContent=label(item);select.append(option)}}
function applyMenuLanguage(language){const lang=language==='de'?'de':'en',text=strings[lang];document.documentElement.lang=lang;document.title=text.menuTitle;document.querySelector('#editor').setAttribute('aria-label',text.menuTitle);document.querySelector('#close').setAttribute('aria-label',text.close);document.querySelector('#close').setAttribute('title',text.close);document.querySelectorAll('[data-i18n]').forEach(node=>{node.textContent=text[node.dataset.i18n]||node.textContent});document.querySelectorAll('[data-i18n-placeholder]').forEach(node=>{node.placeholder=text[node.dataset.i18nPlaceholder]||node.placeholder});return text}
window.addEventListener('message',({data})=>{
 if(data.action==='open'){
  const c=data.config,text=applyMenuLanguage(c.menuLanguage);document.querySelector('#agency').textContent=`${text.authorizedAgency}: ${c.agency}`;
  fillSelect(form.elements.type,c.types,x=>x.code,x=>`${x.code} — ${c.menuLanguage==='de'?(x.labelDe||x.label):x.label}`);
  fillSelect(form.elements.area,c.areas,x=>x.id,x=>c.menuLanguage==='de'?(x.labelDe||x.label):x.label);
  form.elements.message.maxLength=c.maximumMessageLength;editor.classList.remove('hidden');
 }else if(data.action==='alert')showAlert(data);
});
document.querySelector('#close').addEventListener('click',()=>{editor.classList.add('hidden');nui('close')});
form.elements.scope.addEventListener('change',()=>areaWrap.classList.toggle('hidden',form.elements.scope.value!=='area'));
form.elements.readAloud.addEventListener('change',()=>document.querySelector('#voice-language-wrap').classList.toggle('hidden',!form.elements.readAloud.checked));
form.elements.message.addEventListener('input',()=>counter.textContent=`${form.elements.message.value.length} / ${form.elements.message.maxLength}`);
form.addEventListener('submit',async e=>{e.preventDefault();const data=Object.fromEntries(new FormData(form));await nui('send',data);editor.classList.add('hidden');form.reset();document.querySelector('#voice-language-wrap').classList.add('hidden');counter.textContent=''});
document.addEventListener('keydown',e=>{if(e.key==='Escape'&&!editor.classList.contains('hidden')){editor.classList.add('hidden');nui('close')}});
function showAlert(data){
 const a=data.alert;activeAlertId=a.id;clearTimeout(alertTimer);speechSynthesis.cancel();audio.pause();audio.currentTime=0;
 document.querySelector('#system-title').textContent=data.overlay?.title||'EMERGENCY ALERT SYSTEM';
 document.querySelector('#alert-agency').textContent=a.agency;document.querySelector('#alert-title').textContent=a.title;document.querySelector('#alert-message').textContent=a.message;
 alertBox.classList.remove('hidden');
 const ticker=document.querySelector('#alert-message'),tickerViewport=document.querySelector('.ticker-viewport');ticker.classList.remove('run');
 document.documentElement.style.setProperty('--accent',data.overlay?.accent||'#f2d13d');
 let speechStarted=false;
 const speak=()=>{
  if(speechStarted||activeAlertId!==a.id||!a.readAloud||!data.voice?.enabled||!('speechSynthesis'in window))return;
  speechStarted=true;
  const lang=a.voiceLanguage==='de'?'de-DE':'en-US',voices=speechSynthesis.getVoices();
   const playSequence=()=>{
   if(activeAlertId!==a.id)return;
   const currentVoices=speechSynthesis.getVoices();const matchingVoices=currentVoices.filter(v=>v.lang.toLowerCase().startsWith(lang.toLowerCase().slice(0,2)));const male=matchingVoices.find(v=>/\b(male|man|david|mark|guy|james|daniel|alex|fred|tom|john|george|ryan|stefan|markus|conrad|hans|michael|rainer|bernd)\b/i.test(v.name));const selectedVoice=male||matchingVoices[0];
   const makeUtterance=text=>{const utterance=new SpeechSynthesisUtterance(text);utterance.lang=lang;utterance.rate=data.voice.rate??0.8;utterance.pitch=data.voice.pitch??0.76;utterance.volume=data.voice.volume??1;if(selectedVoice)utterance.voice=selectedVoice;return utterance};
   const typeLabel=lang.startsWith('de')?(a.typeLabelDe||a.typeLabel||a.type):(a.typeLabel||a.type);
   const repeatInterval=Math.max(0,Number(data.voice.messageRepeatIntervalSeconds??5))*1000;
   const afterTypePause=Math.max(0,Number(data.voice.pauseAfterTypeSeconds??1.5))*1000;
   const speakMessage=()=>{
    if(activeAlertId!==a.id)return;
    const utterance=makeUtterance(a.message);
    utterance.onend=()=>{if(activeAlertId===a.id)setTimeout(speakMessage,repeatInterval)};
    speechSynthesis.speak(utterance);
   };
   const typeUtterance=makeUtterance(typeLabel);
   typeUtterance.onend=()=>{if(activeAlertId===a.id)setTimeout(speakMessage,afterTypePause)};
   speechSynthesis.speak(typeUtterance);
  };
  if(voices.length)playSequence();else speechSynthesis.addEventListener('voiceschanged',playSequence,{once:true});
 };
 const beginPlayback=()=>{
  if(activeAlertId!==a.id)return;
  if(data.audio?.enabled&&data.audio.siren){
   const sirenUrl=new URL(String(data.audio.siren).replace(/^\/+/,''),document.baseURI).href;
   if(audio.src!==sirenUrl){audio.src=sirenUrl;audio.load();}
   audio.volume=Math.max(0,Math.min(1,Number(data.audio.volume)||.8));audio.onended=speak;audio.onerror=speak;audio.play().catch(speak);
  }else speak();
 };
 requestAnimationFrame(()=>{
  ticker.style.setProperty('--ticker-duration',`${Math.max(12,(ticker.scrollWidth+tickerViewport.clientWidth)/85)}s`);
  ticker.classList.add('run');
  setTimeout(beginPlayback,0);
 });
 const ms=Math.max(1000,(a.expiresAt-Math.floor(Date.now()/1000))*1000);alertTimer=setTimeout(()=>{activeAlertId=null;alertBox.classList.add('hidden');audio.pause();speechSynthesis.cancel()},ms);
}
