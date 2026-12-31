/* Service worker network-first.
   Sempre busca a versão mais nova quando há internet; usa o cache só como
   reserva quando o aparelho está offline. Resolve o cache teimoso do Safari. */
const CACHE='foco-net-v1';
self.addEventListener('install', e=>{ self.skipWaiting(); });
self.addEventListener('activate', e=>{ e.waitUntil((async()=>{
  const keys=await caches.keys();
  await Promise.all(keys.filter(k=>k!==CACHE).map(k=>caches.delete(k)));
  await self.clients.claim();
})()); });
self.addEventListener('fetch', e=>{
  const req=e.request; let url;
  try{ url=new URL(req.url); }catch(_){ return; }
  if(req.method!=='GET' || url.origin!==self.location.origin) return;
  e.respondWith((async()=>{
    try{
      const fresh=await fetch(req,{cache:'no-store'});
      try{ const c=await caches.open(CACHE); c.put(req, fresh.clone()); }catch(_){}
      return fresh;
    }catch(err){
      const cached=await caches.match(req);
      if(cached) return cached;
      throw err;
    }
  })());
});
