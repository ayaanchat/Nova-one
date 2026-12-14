const form=document.getElementById("serviceSearch");
const input=document.getElementById("searchInput");
const cards=[...document.querySelectorAll(".category-card")];
const status=document.getElementById("searchStatus");
const menuToggle=document.getElementById("menuToggle");
const primaryNav=document.getElementById("primaryNav");

function filterCategories(query){
  const term=query.trim().toLocaleLowerCase("hi");
  let visible=0;
  cards.forEach(card=>{
    const haystack=(card.dataset.search+" "+card.innerText).toLocaleLowerCase("hi");
    const match=!term||haystack.includes(term);
    card.hidden=!match;
    if(match) visible++;
  });
  status.textContent=term?(visible+" श्रेणियाँ मिलीं।"):"";
}

form.addEventListener("submit",event=>{
  event.preventDefault();
  filterCategories(input.value);
  document.getElementById("services").scrollIntoView({behavior:"smooth",block:"start"});
});
input.addEventListener("input",()=>filterCategories(input.value));

function closeMenu(){
  if(!menuToggle||!primaryNav) return;
  menuToggle.setAttribute("aria-expanded","false");
  menuToggle.setAttribute("aria-label","मेन्यू खोलें");
  primaryNav.classList.remove("is-open");
}
if(menuToggle&&primaryNav){
  menuToggle.addEventListener("click",()=>{
    const opening=menuToggle.getAttribute("aria-expanded")!=="true";
    menuToggle.setAttribute("aria-expanded",String(opening));
    menuToggle.setAttribute("aria-label",opening?"मेन्यू बंद करें":"मेन्यू खोलें");
    primaryNav.classList.toggle("is-open",opening);
  });
  primaryNav.querySelectorAll("a").forEach(link=>link.addEventListener("click",closeMenu));
  document.addEventListener("keydown",event=>{if(event.key==="Escape") closeMenu();});
  window.addEventListener("resize",()=>{if(window.innerWidth>600) closeMenu();});
}
if("serviceWorker" in navigator){
  window.addEventListener("load",()=>navigator.serviceWorker.register("./service-worker.js").catch(()=>{}));
}
