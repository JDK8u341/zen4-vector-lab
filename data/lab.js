'use strict';
const $=id=>document.getElementById(id);
const opt=(x,label)=>{const n=document.createElement('option');n.value=x;n.textContent=label;return n};
const change=(q,digits=1)=>q===''||q==null?'—':(q>=1?'+':'−')+(Math.abs(q-1)*100).toFixed(digits)+'%';
const num=(q,digits=3)=>q===''||q==null?'—':Number(q).toFixed(digits);
const signed=(q,digits=3)=>(q>0?'+':'')+Number(q).toFixed(digits);
const jumpTo=id=>{let dest=$(id);if(dest){history.replaceState(null,'','#'+id);dest.scrollIntoView({behavior:'instant',block:'start'});}};
const pages=Array.from(document.querySelectorAll('.sheet,#data'));
const jumpLinks=Array.from(document.querySelectorAll('#toc a'));
function active(){
  let cur=pages[0];
  for(let s of pages)if(s.getBoundingClientRect().top<Math.min(190,window.innerHeight*.3))cur=s;
  let ind=cur.id;
  if($('pager').value!==ind)$('pager').value=ind;
  for(const a of jumpLinks){
    const flag=a.getAttribute('href')==='#'+ind;
    if(flag&&!a.hasAttribute('aria-current')){
       a.setAttribute('aria-current','page');
       const box=$('toc'),ar=a.getBoundingClientRect(),br=box.getBoundingClientRect();
       if(ar.bottom>br.bottom-8)box.scrollTop+=ar.bottom-br.bottom+12;
       if(ar.top<br.top+8)box.scrollTop+=ar.top-br.top-12;
    }
    if(!flag)a.removeAttribute('aria-current');
  }
}
$('pager').onchange=e=>jumpTo(e.target.value);
window.addEventListener('scroll',active,{passive:true});
window.addEventListener('resize',active);active();
$('printall').onclick=()=>window.print();
const payload=JSON.parse($('payload').textContent);
const sets=payload.rows, cmp=payload.comp, pos=payload.pos;
const platforms={uProf:'Windows · uProf',self:'WSL2 · 线程',windows:'Windows · 计时',place:'WSL2 · 固定地址'};
const short={uProf:'uProf',self:'WSL2',windows:'Win',place:'同址'};
function panels(){
 const h=$('scrub');
 h.innerHTML='<div class="mini"><label for="delta">移动额外字节流 <b id="dlabel"></b></label><input type="range" id="delta" min="440" max="656" value="512"><div class="pills" id="stops"></div><div class="output" aria-live="polite" id="dbox"></div></div>';
 function draw(){
    const d=Number($('delta').value);$('dlabel').textContent=d+' B';
    $('dbox').replaceChildren();
    ['先读字节 · 第三对','先读 ZMM · 第一对'].forEach((name,i)=>{
        const q=payload.scan[i][d];
        const div=document.createElement('div');
        div.innerHTML='<span>'+name+'</span><strong>'+(q?change(q[0]):'未测')+'</strong><small>'+(q?'中间 50% 为 '+num(q[1])+'–'+num(q[2])+' 倍，胜 '+q[3]+'/32 组':'不在本轮测量区间内')+'</small>';
        $('dbox').append(div);
    });
 }
 for(const d of [511,512,575,576,639,640]){
    const btn=document.createElement('button');btn.textContent=d+' B';btn.type='button';
    btn.onclick=()=>{$('delta').value=d;draw()};$('stops').append(btn);
 }
 $('delta').oninput=draw;draw();
 const u=$('slmove');
 u.innerHTML='<div class="mini"><div class="form"><label>主指针的行内位置 <b id="slabel"></b><input type="range" min="0" max="63" value="0" id="phase"></label><label>两指针的字节差<select id="dist"></select></label></div><p id="observed" aria-live="polite"></p></div>';
 function phase(){
    let s=Number($('phase').value),d=Number($('dist').value||511);
    const ks=Object.keys(pos[s]).map(Number).sort((a,b)=>a-b);
    if(!ks.includes(d))d=ks.reduce((a,b)=>Math.abs(b-d)<Math.abs(a-d)?b:a);
    $('dist').replaceChildren(...ks.map(i=>opt(i,i+' B')));
    $('dist').value=String(d);$('slabel').textContent=s+' B';
    let L=Math.floor((s+d)/64);
    $('observed').innerHTML='当前相隔 <b>'+L+' 行</b>。按行距预测的敏感范围为 <b>'+(512-s)+'–'+(575-s)+' B</b>。此点实测 <b>'+change(pos[s][d])+'</b>。仅列出该起点实测过的 d 值。';
 }
 $('phase').oninput=phase;$('dist').onchange=phase;phase();
 if($('compilerlab')){
    $('compilerlab').innerHTML='<div class="mini"><b>比较四种求和代码的实测吞吐</b><div class="form"><label>编译器<select id="cc"><option value="gcc">GCC 15.2</option><option value="clang">Clang 22.1</option></select></label><label>主流跨度<select id="appsize"></select></label><label>行内偏移<select id="mis"><option value="0">0 B</option><option value="1">1 B</option><option value="32">32 B</option></select></label></div><div id="appstats" aria-live="polite"></div></div>';
    for(let s of [8,256,1024,2048,4096,8192,16384,65536])$('appsize').add(opt(s,s<1024?s+' KiB':s/1024+' MiB'));
    $('appsize').value='4096';
    function compare(){
        const x=cmp.find(v=>v.cc===$('cc').value&&v.kib===Number($('appsize').value)&&v.offset===Number($('mis').value));
        const peak=Math.max(...[x.direct,x.shifted,x.fused256,x.fused512]);
        $('appstats').innerHTML=['direct','shifted','fused256','fused512'].map((v,i)=>'<div class="abar"><span>'+v+'</span><div><i style="width:'+(100*x[v]/peak).toFixed(2)+'%"></i></div><b>'+num(x[v],1)+'</b><strong>'+(i?change(x[['','shiftedDirect','ymmDirect','zmmDirect'][i]]):'基准')+'</strong></div>').join('')+'<small>单位为 GB/s。条长表示绝对中位数，百分比为各组对原版的比值中位数。两者单独计算。</small>';
    }
    for(let t of ['cc','appsize','mis'])$(t).onchange=compare;compare();
 }
}
panels();
let filtered=[],pg=0,selected=null;
const count=16;
const metric=(v,k)=>v[k]!==''&&v[k]!=null;
const tests=[...new Set(sets.map(v=>v.test))].sort();
const locations=[...new Set(sets.map(v=>v.source))];
for(const key of locations)$('platform').add(opt(key,platforms[key]));
for(const t of tests)$('plan').add(opt(t,t+'　'+(payload.labels[t]||'')));
for(const e of [...new Set(sets.map(v=>v.group))].sort())$('group').add(opt(e,e));
for(const r of sets)r.search=[r.tag,r.fnA,r.fnB,r.dA,r.dB,r.group,r.test,r.source,r.kib,payload.labels[r.test],...Object.keys(r.counters)].join(' ').toLowerCase();
function detail(r){
   selected=r;
   for(const tr of $('rows').children)tr.classList.toggle('selected',tr.dataset.key===String(r.id));
   const t=$('detail');
   const pair=(a,b,key,n=3)=>'<tr><td>'+key+'</td><td class="nr">'+num(a,n)+'</td><td class="nr">'+num(b,n)+'</td><td class="nr">'+(a!==''&&b!==''?signed(b-a,n):'—')+'</td></tr>';
   const ratio=(key,title)=>!metric(r,key)?'':('<div><span>'+title+'</span><strong>'+change(r[key],2)+'</strong><small>中间 50% '+num(r[key+'25'])+'–'+num(r[key+'75'])+' 倍 · B 胜 '+r[key+'Wins']+' / '+r.pairs+'</small></div>');
   let setting=r.test==='samehint'||r.test==='hint'?'提示指针偏移':['cg','cc','cgu','ccu','fg','fc'].includes(r.test)?'起点行内偏移':'第二路字节偏移';
   const parts=['<h3>'+platforms[r.source]+' / '+r.test+' / '+r.tag+'</h3>',
    '<p>'+r.kib+' KiB · 处理器编号 '+r.cpu+' · '+r.group+' 组'+(metric(r,'ok')?' · 通过进度核对 '+r.ok+' / '+r.pairs:'')+'</p>',
    '<p>A　<code>'+r.fnA+'</code>　'+setting+' '+r.dA+' B<br>B　<code>'+r.fnB+'</code>　'+setting+' '+r.dB+' B</p>',
    '<div class="output">'+ratio('rate','每周期吞吐')+ratio('speed','按秒吞吐')+'</div>',
    '<div class="twrap compact"><table><thead><tr><th class="lf">指标</th><th class="nr">A</th><th class="nr">B</th><th class="nr">B − A</th></tr></thead><tbody>',
    pair(r.AGBs,r.BGBs,'主流跨度 GB/s',2)];
   if(metric(r,'rate'))parts.push(pair(r.Acyc,r.Bcyc,'周期 / 行'),pair(r.Aipc,r.Bipc,'IPC'));
   for(let [k,[a,b]]of Object.entries(r.counters)){
     let label=payload.events[k]||['',k];
     parts.push(pair(a,b,label[0]+' '+label[1],5));
   }
   parts.push('</tbody></table></div><small>事件通常以每条 64 B 主流跨度归一化，MAB 平均占用按每周期算。A/B 各列独立取中位数。此处只汇总这个标签与该事件组，正文可能合并多个组。部分微基准按跨度计数，不代表实际搬运的字节数。</small>');
   t.innerHTML=parts.join('');
}
function render(){
  const a=pg*count,end=Math.min(filtered.length,a+count);
  $('total').textContent='匹配 '+filtered.length.toLocaleString('zh-CN')+' / '+sets.length.toLocaleString('zh-CN')+' 行';
  $('span').textContent=filtered.length?(a+1)+'–'+end+' / '+filtered.length:'无匹配';
  $('first').disabled=$('prev').disabled=pg===0;
  $('last').disabled=$('next').disabled=end===filtered.length;
  $('rows').replaceChildren();
  for(let i=a;i<end;i++){
    let r=filtered[i],tr=document.createElement('tr');
    tr.dataset.key=String(r.id);
    tr.innerHTML='<td><button class="rowbtn">'+r.tag+'</button></td><td>'+short[r.source]+'</td><td>'+r.test+'</td><td>'+r.group+'</td><td class="nr">'+r.pairs+'</td><td class="nr">'+change(r.rate)+'</td><td class="nr">'+change(r.speed)+'</td>';
    tr.onclick=()=>{detail(r);if(innerWidth<830)$('detail').scrollIntoView({block:'start'})};$('rows').append(tr);
  }
  if(filtered.length)detail(filtered[a]);else $('detail').innerHTML='<p>没有匹配项。请清空筛选或减少关键词。</p>';
}
function filter(){
  const ks=$('query').value.toLowerCase().trim().split(/\s+/),p=$('platform').value,t=$('plan').value,g=$('group').value;
  filtered=sets.filter(r=>(!p||r.source===p)&&(!t||r.test===t)&&(!g||r.group===g)&&ks.every(k=>r.search.includes(k)));
  const mode=$('sort').value;
  if(mode!=='id')filtered.sort((a,b)=>metric(b,mode)&&metric(a,mode)?b[mode]-a[mode]:Number(metric(b,mode))-Number(metric(a,mode)));
  pg=0;render();
}
function reset(t=''){
  $('query').value='';$('sort').value='id';$('platform').value='';$('plan').value=t;$('group').value='';filter();
}
$('first').onclick=()=>{pg=0;render()};$('prev').onclick=()=>{pg--;render()};
$('next').onclick=()=>{pg++;render()};$('last').onclick=()=>{pg=Math.floor((filtered.length-1)/count);render()};
for(let id of ['platform','plan','group','sort'])$(id).onchange=filter;
$('query').oninput=filter;$('clear').onclick=()=>reset();
for(const btn of document.querySelectorAll('[data-find]'))btn.onclick=()=>{reset(btn.dataset.find);jumpTo('data')};
$('download').onclick=()=>{
 const keys=['source','test','tag','group','pairs','kib','fnA','fnB','dA','dB','cpu','rate','speed','rate25','rate75','rateWins','speed25','speed75','speedWins','AGBs','BGBs','Acyc','Bcyc','Aipc','Bipc','ok'];
 let lines=[keys.join(',')];
 for(const v of filtered)lines.push(keys.map(k=>v[k]).join(','));
 const link=document.createElement('a'),url=URL.createObjectURL(new Blob([lines.join('\r\n')],{type:'text/csv;charset=utf-8'}));
 link.href=url;link.download='Zen4-selected.csv';link.click();setTimeout(()=>URL.revokeObjectURL(url),1000);
};
reset();
