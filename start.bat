@echo off
cd /d "%~dp0"
echo Starting review tool at http://localhost:5177 (close this window to stop)
start "" http://localhost:5177/index.html
python -m http.server 5177 --bind 127.0.0.1 || node -e "const h=require('http'),f=require('fs'),p=require('path');h.createServer((q,r)=>{let u=decodeURIComponent(q.url.split('?')[0]);if(u==='/')u='/index.html';f.readFile(p.join(process.cwd(),u),(e,d)=>{if(e){r.writeHead(404);r.end();return}r.writeHead(200,{'Content-Type':{'.html':'text/html;charset=utf-8','.js':'text/javascript'}[p.extname(u)]||'application/octet-stream'});r.end(d)})}).listen(5177)"
