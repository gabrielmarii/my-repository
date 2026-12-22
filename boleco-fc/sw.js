/* Boleco FC: deixa o jogo abrir sem internet e ser instalado no PC e no celular.
   A página do jogo vem sempre da internet quando há conexão (assim as atualizações chegam sozinhas);
   sem conexão, abre a última cópia guardada. */
var C="boleco-fc-1",F=["./","./manifest.webmanifest","./icon-192.png","./icon-512.png","./icon-maskable-512.png"];
self.addEventListener("install",function(e){
  e.waitUntil(caches.open(C).then(function(c){return c.addAll(F.map(function(u){return new Request(u,{cache:"reload"})}))}).then(function(){return self.skipWaiting()}));
});
self.addEventListener("activate",function(e){
  e.waitUntil(caches.keys().then(function(k){return Promise.all(k.filter(function(n){return n.indexOf("boleco-fc-")===0&&n!==C}).map(function(n){return caches.delete(n)}))}).then(function(){return self.clients.claim()}));
});
function keep(k,r){if(r&&(r.ok||r.type==="opaque")){var x=r.clone();return caches.open(C).then(function(c){return c.put(k,x)}).then(function(){return r},function(){return r})}return r}
self.addEventListener("fetch",function(e){
  var q=e.request,u=new URL(q.url),base=new URL("./",self.location).pathname;
  if(q.method!=="GET")return;
  if(q.mode==="navigate"){
    if(u.pathname!==base&&u.pathname!==base+"index.html")return;
    var net=fetch(q).then(function(r){return keep("./",r)});
    e.waitUntil(net.catch(function(){}));
    /* internet muito lenta: depois de 5 segundos usa a cópia guardada, se existir */
    var slow=new Promise(function(ok){setTimeout(function(){caches.match("./").then(function(r){if(r)ok(r)})},5000)});
    e.respondWith(Promise.race([net,slow]).catch(function(){return caches.match("./").then(function(r){return r||Response.error()})}));
    return;
  }
  var font=u.hostname==="fonts.googleapis.com"||u.hostname==="fonts.gstatic.com";
  if(font||u.origin===self.location.origin&&u.pathname.indexOf(base)===0&&/\.(png|webmanifest)$/.test(u.pathname))
    e.respondWith(caches.match(q).then(function(r){return r||fetch(q).then(function(n){return keep(q,n)})}));
});
