const form=document.getElementById("serviceSearch");
const input=document.getElementById("searchInput");
const cards=[...document.querySelectorAll(".category-card")];
const status=document.getElementById("searchStatus");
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
if("serviceWorker" in navigator){
  window.addEventListener("load",()=>navigator.serviceWorker.register("./service-worker.js").catch(()=>{}));
}