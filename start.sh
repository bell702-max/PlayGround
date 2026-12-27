#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${PROJECT_DIR:-$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)}"
cd "$PROJECT_DIR"
PORT="${PORT:-3000}"
OPENCODE_WEB_DIR="${OPENCODE_WEB_DIR:-/home/runner/work/_temp/omgithub-web}"
STATIC_DIR=""

run_timed() {
  printf '[timing]'
  printf ' %q' "$@"
  printf '\n'
  /usr/bin/time -p "$@"
}

if [[ -f "$PROJECT_DIR/package.json" ]]; then
  if [[ -f "$PROJECT_DIR/package-lock.json" ]]; then
    run_timed npm ci --no-audit --no-fund
  else
    run_timed npm install --no-audit --no-fund
  fi
  if node -e "const p=require('./package.json'); process.exit(p.scripts?.build ? 0 : 1)"; then
    run_timed npm run build
  fi
  if [[ -f "$PROJECT_DIR/dist/index.html" ]]; then
    STATIC_DIR="$PROJECT_DIR/dist"
  elif [[ -f "$PROJECT_DIR/build/index.html" ]]; then
    STATIC_DIR="$PROJECT_DIR/build"
  elif [[ -f "$PROJECT_DIR/index.html" ]]; then
    STATIC_DIR="$PROJECT_DIR"
  else
    echo 'Build completed, but no static index.html was found in dist/, build/, or the project root.' >&2
    exit 1
  fi
elif [[ -f "$PROJECT_DIR/dist/index.html" ]]; then
  STATIC_DIR="$PROJECT_DIR/dist"
elif [[ -f "$PROJECT_DIR/index.html" ]]; then
  STATIC_DIR="$PROJECT_DIR"
else
  STATIC_DIR="$PROJECT_DIR/dist"
  run_timed mkdir -p "$STATIC_DIR"
  echo '[timing] generate self-contained static fallback game'
  /usr/bin/time -p tee "$STATIC_DIR/index.html" >/dev/null <<'HTML'
<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1,maximum-scale=1,user-scalable=no"><meta name="theme-color" content="#08121b"><title>LAST ROUTE — Night Shift</title>
<style>
:root{color-scheme:dark;font-family:Inter,ui-sans-serif,system-ui,-apple-system,Segoe UI,sans-serif}*{box-sizing:border-box}html,body{margin:0;width:100%;height:100%;overflow:hidden;background:#07121d;color:#eef8ff}#game{position:fixed;inset:0;width:100%;height:100%;display:block}.shade{position:fixed;inset:0;pointer-events:none;background:linear-gradient(180deg,rgba(4,12,22,.55),transparent 25%,transparent 65%,rgba(4,11,18,.55))}.top{position:fixed;top:max(14px,env(safe-area-inset-top));left:50%;transform:translateX(-50%);width:min(980px,calc(100% - 28px));display:flex;justify-content:space-between;align-items:flex-start;gap:12px;pointer-events:none}.brand,.stats,.objective{border:1px solid #ffffff27;background:#07131dcc;box-shadow:0 12px 40px #0005;backdrop-filter:blur(10px);border-radius:14px}.brand{padding:10px 15px}.eyebrow{font-size:9px;letter-spacing:.25em;color:#69d8ff;font-weight:900}.brand strong{display:block;font-size:15px;letter-spacing:.08em;margin-top:3px}.stats{display:flex;gap:18px;padding:10px 14px;font-size:12px;font-weight:800}.stat span{color:#7d97a7;font-size:9px;letter-spacing:.12em;display:block;margin-bottom:3px}.objective{position:fixed;top:82px;left:50%;transform:translateX(-50%);padding:8px 13px;color:#c5d6df;font-size:11px;white-space:nowrap}.objective b{color:#f4c56a}.meter{height:4px;width:86px;background:#ffffff20;border-radius:4px;margin-top:5px;overflow:hidden}.meter i{height:100%;display:block;width:100%;background:#ff636e;transition:width .2s}.bottom{position:fixed;left:50%;bottom:max(15px,env(safe-area-inset-bottom));transform:translateX(-50%);width:min(980px,calc(100% - 28px));display:flex;justify-content:space-between;align-items:flex-end;pointer-events:none}.hint,.route{padding:9px 12px;border:1px solid #ffffff20;background:#07131dcc;border-radius:12px;color:#b8cbd5;font-size:10px;letter-spacing:.04em}.hint b{color:#fff}.route{text-align:right}.route strong{color:#73dcff;font-size:13px}.overlay{position:fixed;inset:0;display:grid;place-items:center;background:radial-gradient(ellipse at 50% 43%,#0d2533a8,#050c15d9 72%);z-index:5}.card{width:min(520px,calc(100% - 32px));padding:clamp(24px,6vw,48px);text-align:center;border:1px solid #b2ecff35;border-radius:24px;background:linear-gradient(145deg,#102531ee,#08121bee);box-shadow:0 30px 100px #0009}.tag{color:#65dbff;font-size:10px;letter-spacing:.28em;font-weight:900}.card h1{font-size:clamp(34px,8vw,60px);line-height:.95;letter-spacing:-.06em;margin:15px 0 12px}.card p{color:#b4c6cf;line-height:1.55;font-size:14px;margin:0 auto 22px;max-width:380px}.start{border:0;border-radius:12px;padding:14px 22px;background:#70dcff;color:#07141d;font-weight:1000;font-size:13px;letter-spacing:.14em;box-shadow:0 0 32px #65d8ff55;cursor:pointer}.small{color:#77909c;font-size:10px;margin-top:13px}.touch{display:none;position:fixed;left:18px;right:18px;bottom:max(65px,env(safe-area-inset-bottom));justify-content:space-between;pointer-events:none}.touch button{pointer-events:auto;border:1px solid #ffffff35;background:#08151dcc;color:white;border-radius:50%;width:58px;height:58px;font-weight:900;font-size:20px;touch-action:none}.touch .hit{width:78px;height:78px;border-color:#65d8ff88;background:#0a2b3cdd;color:#7ce1ff;font-size:11px;letter-spacing:.08em}@media(max-width:650px){.top{width:calc(100% - 20px);top:10px}.brand{padding:8px 10px}.brand strong{font-size:12px}.stats{gap:9px;padding:8px 10px;font-size:10px}.stat span{font-size:8px}.objective{top:68px;font-size:9px}.bottom{width:calc(100% - 20px);bottom:10px}.hint{max-width:58%;font-size:9px}.route{font-size:9px}.touch{display:flex}.card{padding:28px 22px}.card p{font-size:13px}}
</style></head><body>
<canvas id="game" aria-label="Night city game scene"></canvas><div class="shade"></div>
<div class="top"><div class="brand"><div class="eyebrow">NIGHT SHIFT · DISTRICT 09</div><strong>LAST ROUTE</strong></div><div class="stats"><div class="stat"><span>DRIVER</span>RAY</div><div class="stat"><span>VITALS</span><div class="meter"><i id="health"></i></div></div><div class="stat"><span>THREATS</span><b id="count">0</b></div></div></div>
<div class="objective">CLEAR THE STREET · <b><span id="score">0</span> / 12</b></div>
<div class="bottom"><div class="hint"><b>A / D</b> MOVE &nbsp; <b>SPACE</b> SWING &nbsp; <b>SHIFT</b> DASH</div><div class="route">ROUTE 09<br><strong id="clock">01:30</strong></div></div>
<div class="touch"><button id="left" aria-label="Move left">‹</button><button id="hit" class="hit">PUNCH</button><button id="right" aria-label="Move right">›</button></div>
<div id="overlay" class="overlay"><div class="card"><div class="tag">THE CITY DOESN’T SLEEP</div><h1>LAST<br>ROUTE</h1><p>Your bus is the last safe place in this district. Clear a path through the night crowd and make it to the depot.</p><button id="start" class="start">START NIGHT SHIFT</button><div class="small">MOVE WITH A / D OR ← / → · SWING WITH SPACE</div></div></div>
<script>
(()=>{'use strict';const canvas=document.querySelector('#game'),ctx=canvas.getContext('2d'),healthUI=document.querySelector('#health'),countUI=document.querySelector('#count'),scoreUI=document.querySelector('#score'),clockUI=document.querySelector('#clock'),overlay=document.querySelector('#overlay');let W=0,H=0,dpr=1,last=0,active=false,player=0,hp=100,score=0,elapsed=0,swing=0,spawn=0,keys={},enemies=[],cars=[],sparks=[];const clamp=(v,a,b)=>Math.max(a,Math.min(b,v)),rand=(a,b)=>a+Math.random()*(b-a);function resize(){dpr=Math.min(devicePixelRatio||1,2);W=innerWidth;H=innerHeight;canvas.width=Math.round(W*dpr);canvas.height=Math.round(H*dpr);ctx.setTransform(dpr,0,0,dpr,0,0)}addEventListener('resize',resize);resize();
function building(x,w,h,seed){let top=H*.37-h;ctx.fillStyle=seed%2?'#111f2b':'#172a36';ctx.fillRect(x,top,w,h);ctx.fillStyle='#213846';ctx.fillRect(x,top,w,5);let cols=Math.max(2,Math.floor(w/18));for(let c=0;c<cols;c++)for(let y=top+13;y<H*.36-3;y+=19){if(((c*7+Math.floor(y/19)+seed)%5)!==0){ctx.fillStyle=((c+Math.floor(y/19)+seed)%4===0)?'#e5b86655':'#5ac5e044';ctx.fillRect(x+5+c*(w-10)/cols,y,Math.max(2,w/cols-5),7)}}ctx.fillStyle='#061019';ctx.fillRect(x+2,H*.34,w-4,H*.03)}
function background(t){let sky=ctx.createLinearGradient(0,0,0,H);sky.addColorStop(0,'#071522');sky.addColorStop(.5,'#173044');sky.addColorStop(1,'#66736b');ctx.fillStyle=sky;ctx.fillRect(0,0,W,H);ctx.fillStyle='#c1e6e8';ctx.globalAlpha=.72;ctx.beginPath();ctx.arc(W*.77,H*.15,Math.min(W,H)*.045,0,Math.PI*2);ctx.fill();ctx.globalAlpha=1;for(let i=0;i<17;i++){let bw=W*(.035+(i%4)*.009),x=(i/17)*W-W*.02;let bh=H*(.15+((i*37)%29)/100);building(x,bw,bh,i)}let horizon=H*.365;ctx.fillStyle='#263a3f';ctx.fillRect(0,horizon,W,H-horizon);let van=W*.5;ctx.fillStyle='#36404a';ctx.beginPath();ctx.moveTo(van-W*.12,horizon);ctx.lineTo(van+W*.12,horizon);ctx.lineTo(W*1.03,H);ctx.lineTo(-W*.03,H);ctx.fill();ctx.fillStyle='#17242b';ctx.beginPath();ctx.moveTo(van-W*.17,horizon);ctx.lineTo(van-W*.12,horizon);ctx.lineTo(-W*.03,H);ctx.lineTo(-W*.16,H);ctx.fill();ctx.beginPath();ctx.moveTo(van+W*.12,horizon);ctx.lineTo(van+W*.17,horizon);ctx.lineTo(W*1.16,H);ctx.lineTo(W*1.03,H);ctx.fill();ctx.strokeStyle='#e3ba6e77';ctx.lineWidth=2;ctx.beginPath();ctx.moveTo(van-W*.115,horizon);ctx.lineTo(-W*.03,H);ctx.moveTo(van+W*.115,horizon);ctx.lineTo(W*1.03,H);ctx.stroke();for(let i=0;i<8;i++){let z=((i/8+(t*.12)%1)%1),y=horizon+z*z*(H-horizon),half=(W*.12+z*W*.39),dash=4+z*32;ctx.fillStyle='#f8e6ab';ctx.globalAlpha=.22+z*.45;ctx.fillRect(van-dash/2,y,dash,Math.max(2,z*15));ctx.globalAlpha=1}for(let side of [-1,1]){for(let i=0;i<5;i++){let z=(i/5+(t*.08)%1)%1,y=horizon+z*z*(H-horizon),x=van+side*(W*.19+z*W*.43);ctx.fillStyle=i%2?'#d8a961':'#5ed2e5';ctx.globalAlpha=.3+z*.5;ctx.fillRect(x-2,y-19*z,4,19*z);ctx.globalAlpha=1;ctx.beginPath();ctx.arc(x,y-20*z,3*z+1,0,Math.PI*2);ctx.fillStyle='#ffe2a0';ctx.fill()}}}
function projection(x,z){let y=H*.365+z*z*(H*.635),half=W*(.12+z*.39);return {x:W*.5+x*half,y,scale:.16+z*1.15}}
function person(e){let p=projection(e.x,e.z),s=p.scale;ctx.save();ctx.translate(p.x,p.y);ctx.scale(s,s);ctx.fillStyle='#0007';ctx.beginPath();ctx.ellipse(0,1,16,5,0,0,7);ctx.fill();ctx.fillStyle='#25232a';ctx.fillRect(-10,-25,8,25);ctx.fillRect(3,-25,8,25);ctx.fillStyle=e.glow?'#754d50':'#43515a';ctx.fillRect(-13,-53,27,31);ctx.fillStyle='#b8a18e';ctx.beginPath();ctx.arc(0,-62,10,0,7);ctx.fill();ctx.fillStyle='#ff5a6c';ctx.fillRect(-5,-63,3,2);ctx.fillRect(3,-63,3,2);ctx.strokeStyle='#2c2d34';ctx.lineWidth=7;ctx.beginPath();ctx.moveTo(-11,-48);ctx.lineTo(-19,-31);ctx.moveTo(11,-48);ctx.lineTo(18,-33);ctx.stroke();ctx.restore()}
function hero(){let x=W*.5+player*W*.28,y=H*.82,s=Math.min(W/900,H/650);ctx.save();ctx.translate(x,y);ctx.scale(s,s);ctx.fillStyle='#0007';ctx.beginPath();ctx.ellipse(0,3,34,10,0,0,7);ctx.fill();if(swing>0){ctx.strokeStyle='#6be4ff';ctx.lineWidth=5;ctx.globalAlpha=Math.min(1,swing*3);ctx.beginPath();ctx.arc(3,-44,48,-1.2,1.3);ctx.stroke();ctx.globalAlpha=1}ctx.fillStyle='#172b44';ctx.fillRect(-20,-48,15,48);ctx.fillRect(5,-48,15,48);ctx.fillStyle='#151a20';ctx.fillRect(-23,-5,20,7);ctx.fillRect(3,-5,21,7);ctx.fillStyle='#e27c38';ctx.fillRect(-23,-94,46,49);ctx.fillStyle='#243f55';ctx.fillRect(-7,-91,14,39);ctx.fillStyle='#efc49a';ctx.beginPath();ctx.arc(0,-107,15,0,7);ctx.fill();ctx.fillStyle='#151a21';ctx.fillRect(-15,-121,30,7);ctx.fillRect(-9,-128,18,8);ctx.fillStyle='#e8f3f5';ctx.fillRect(-7,-110,4,3);ctx.fillRect(4,-110,4,3);ctx.strokeStyle='#c98f67';ctx.lineWidth=8;ctx.beginPath();ctx.moveTo(-21,-85);ctx.lineTo(-29,-54);ctx.moveTo(21,-85);ctx.lineTo(29,-55);ctx.stroke();ctx.fillStyle='#ffe08a';ctx.fillRect(-17,-86,5,6);ctx.restore()}
function car(c){let p=projection(c.x,c.z),s=p.scale*1.35;ctx.save();ctx.translate(p.x,p.y);ctx.scale(s,s);ctx.fillStyle='#0008';ctx.beginPath();ctx.ellipse(0,2,31,9,0,0,7);ctx.fill();ctx.fillStyle=c.bus?'#e4ad43':c.color;ctx.beginPath();ctx.moveTo(-31,-5);ctx.lineTo(-25,-22);ctx.lineTo(-14,-29);ctx.lineTo(18,-29);ctx.lineTo(28,-19);ctx.lineTo(32,-4);ctx.closePath();ctx.fill();ctx.fillStyle='#8de4ef';ctx.fillRect(-17,-24,14,12);ctx.fillRect(2,-24,12,12);ctx.fillStyle='#ff5d53';ctx.fillRect(-27,-9,7,5);ctx.fillRect(21,-9,7,5);if(c.bus){ctx.fillStyle='#fff0bd';ctx.font='bold 6px sans-serif';ctx.fillText('NIGHT LINE',-12,-15)}ctx.restore()}
function spawnEnemy(){enemies.push({x:rand(-.8,.8),z:.06,glow:Math.random()>.5,speed:rand(.055,.105)})}function punch(){if(!active)return;swing=.32;let px=player;let target=enemies.findIndex(e=>e.z>.53&&e.z<.96&&Math.abs(e.x-px)<.31);if(target>=0){let e=enemies.splice(target,1)[0],p=projection(e.x,e.z);for(let i=0;i<9;i++)sparks.push({x:p.x,y:p.y-30,z:rand(-2,2),life:rand(.25,.55)});score++;scoreUI.textContent=score;if(score>=12)finish(true)}}function finish(win){active=false;overlay.style.display='grid';overlay.querySelector('.tag').textContent=win?'ROUTE COMPLETE':'SHIFT ENDED';overlay.querySelector('h1').innerHTML=win?'YOU MADE<br>THE LAST STOP':'THE NIGHT<br>WON';overlay.querySelector('p').textContent=win?'The depot lights are on. The whole district made it home.':'The route is still out there. Catch your breath, driver, then try again.';document.querySelector('#start').textContent='RUN IT BACK'}
function update(dt){if(!active)return;elapsed+=dt;if(keys.ArrowLeft||keys.a)player-=dt*1.2;if(keys.ArrowRight||keys.d)player+=dt*1.2;if(keys.Shift)player+=(Math.random()-.5)*dt*.03;player=clamp(player,-.88,.88);swing=Math.max(0,swing-dt);spawn-=dt;if(spawn<=0){spawnEnemy();if(Math.random()>.45)spawnEnemy();spawn=rand(1.1,1.8)}for(let i=enemies.length-1;i>=0;i--){let e=enemies[i];e.z+=dt*e.speed;if(e.z>.91){if(Math.abs(e.x-player)<.55){hp-=18;healthUI.style.width=hp+'%';if(hp<=0){finish(false);return}}enemies.splice(i,1)}}for(let c of cars){c.z+=dt*.15;if(c.z>1.1)c.z=-.2}if(cars.length<5)cars.push({x:Math.random()>.5?-.48:.48,z:-Math.random()*.8,bus:Math.random()>.8,color:['#42a8b7','#d55f55','#758bd1','#e7a847'][Math.floor(Math.random()*4)]});for(let i=sparks.length-1;i>=0;i--){sparks[i].life-=dt;if(sparks[i].life<=0)sparks.splice(i,1)}let left=Math.max(0,90-elapsed);clockUI.textContent='0'+Math.floor(left/60)+':'+String(Math.floor(left%60)).padStart(2,'0');countUI.textContent=enemies.length;if(left===0)finish(true)}
function draw(t){background(t);cars.sort((a,b)=>a.z-b.z).forEach(car);enemies.sort((a,b)=>a.z-b.z).forEach(person);hero();for(let s of sparks){ctx.globalAlpha=Math.max(0,s.life*2);ctx.fillStyle='#9ceeff';ctx.beginPath();ctx.arc(s.x+s.z*30,s.y-22,3,0,7);ctx.fill();ctx.globalAlpha=1}}
function loop(ts){let dt=Math.min(.04,(ts-last)/1000||0);last=ts;update(dt);draw(ts/1000);requestAnimationFrame(loop)}requestAnimationFrame(loop);function start(){if(active)return;player=0;hp=100;score=0;elapsed=0;enemies=[];cars=[];scoreUI.textContent='0';healthUI.style.width='100%';overlay.style.display='none';overlay.querySelector('.tag').textContent='THE CITY DOESN’T SLEEP';overlay.querySelector('h1').innerHTML='LAST<br>ROUTE';active=true;last=performance.now()}document.querySelector('#start').addEventListener('click',start);addEventListener('keydown',e=>{keys[e.key]=true;if([' ','ArrowLeft','ArrowRight','ArrowUp','ArrowDown'].includes(e.key))e.preventDefault();if(e.code==='Space'&&!e.repeat)punch()});addEventListener('keyup',e=>keys[e.key]=false);for(let id of ['left','right']){let b=document.querySelector('#'+id);b.addEventListener('pointerdown',e=>{e.preventDefault();keys[id==='left'?'ArrowLeft':'ArrowRight']=true});for(let ev of ['pointerup','pointercancel','pointerleave'])b.addEventListener(ev,()=>keys[id==='left'?'ArrowLeft':'ArrowRight']=false)}document.querySelector('#hit').addEventListener('pointerdown',e=>{e.preventDefault();punch()});canvas.addEventListener('pointerdown',()=>{if(active)punch()})})();
</script></body></html>
HTML
fi

run_timed node - "$PROJECT_DIR" "$STATIC_DIR" "$OPENCODE_WEB_DIR" <<'NODE'
const fs = require('node:fs');
const path = require('node:path');
const [project, directory, metadataDir] = process.argv.slice(2);
fs.mkdirSync(metadataDir, { recursive: true });
fs.writeFileSync(path.join(metadataDir, 'deployment-output.json'), JSON.stringify({ project: path.resolve(project), directory: path.resolve(directory) }));
NODE

export PROJECT_DIR STATIC_DIR PORT
printf '[timing] foreground static server on port %s\n' "$PORT"
/usr/bin/time -p node - <<'NODE'
const http = require('node:http');
const fs = require('node:fs');
const path = require('node:path');
const root = path.resolve(process.env.STATIC_DIR);
const types = {'.html':'text/html; charset=utf-8','.js':'text/javascript; charset=utf-8','.css':'text/css; charset=utf-8','.json':'application/json','.svg':'image/svg+xml','.png':'image/png','.jpg':'image/jpeg','.webp':'image/webp','.ico':'image/x-icon'};
const server = http.createServer((req, res) => {
  let pathname;
  try { pathname = decodeURIComponent(new URL(req.url, 'http://localhost').pathname); } catch { res.writeHead(400).end('Bad request'); return; }
  const file = path.resolve(root, '.' + pathname);
  if (file !== root && !file.startsWith(root + path.sep)) { res.writeHead(403).end('Forbidden'); return; }
  let target = file;
  try { if (fs.statSync(target).isDirectory()) target = path.join(target, 'index.html'); }
  catch { if (pathname === '/') target = path.join(root, 'index.html'); else { res.writeHead(404).end('Not found'); return; } }
  fs.readFile(target, (error, data) => {
    if (error) { res.writeHead(error.code === 'ENOENT' ? 404 : 500).end('Not found'); return; }
    res.writeHead(200, {'Content-Type': types[path.extname(target)] || 'application/octet-stream', 'Cache-Control':'no-store', 'X-Content-Type-Options':'nosniff'});
    if (req.method === 'HEAD') res.end(); else res.end(data);
  });
});
server.listen(Number(process.env.PORT || 3000), '0.0.0.0', () => console.log(`Static app serving ${root} on ${process.env.PORT || 3000}`));
for (const signal of ['SIGINT','SIGTERM']) process.on(signal, () => server.close(() => process.exit(0)));
NODE
