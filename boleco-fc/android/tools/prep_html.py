# Gera assets/index.html a partir do HTML do jogo: fontes locais + ponte Android. Não altera a lógica do jogo.
import sys,re
src,dst=sys.argv[1],sys.argv[2]
s=open(src,encoding='utf-8').read()
s,n=re.subn(r'<link rel="preconnect"[^>]*>\s*',"",s)
s,m=re.subn(r'<link href="https://fonts\.googleapis\.com/css2[^"]*" rel="stylesheet">','<link href="fonts/fonts.css" rel="stylesheet">',s)
assert m==1,"link de fontes não encontrado"
bridge='''<script>
/* Ponte Android (só no app): botão Voltar e salvar ao sair */
window.__bolecoBack=function(){
  try{
    var sh=document.getElementById("sheet");
    if(sh&&sh.classList.contains("on")){close();return "ok"}
    var g=document.getElementById("game"),pz=document.getElementById("gpz");
    if(g&&getComputedStyle(g).display!=="none"&&pz){pz.click();return "ok"}
  }catch(e){}
  return "exit";
};
window.__bolecoSave=function(){try{save(true)}catch(e){}};
</script>
'''
i=s.rfind('</body>')
s=s[:i]+bridge+s[i:] if i>=0 else s+bridge
open(dst,'w',encoding='utf-8').write(s)
print("ok",n,m)
