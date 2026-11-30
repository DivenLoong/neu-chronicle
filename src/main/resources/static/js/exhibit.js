(() => {
  const nav = document.querySelector(".main-nav");
  const toggle = document.querySelector(".menu-toggle");
  if (nav && toggle) {
    toggle.addEventListener("click", () => {
      const open = nav.classList.toggle("open");
      toggle.setAttribute("aria-expanded", String(open));
    });
    nav.querySelectorAll("a").forEach(link => {
      if (new URL(link.href).pathname === location.pathname) link.setAttribute("aria-current","page");
    });
    document.addEventListener("keydown", e => {
      if (e.key === "Escape" && nav.classList.contains("open")) {
        nav.classList.remove("open");
        toggle.setAttribute("aria-expanded", "false");
        toggle.focus();
      }
    });
  }
  const reduced = matchMedia("(prefers-reduced-motion: reduce)").matches;
  if (!reduced && "IntersectionObserver" in window) {
    const observer = new IntersectionObserver(entries => entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.classList.remove("pending");
        observer.unobserve(entry.target);
      }
    }),{threshold:.1});
    document.querySelectorAll("[data-reveal]").forEach(el => {
      el.classList.add("pending");
      observer.observe(el);
    });
  }
  document.querySelectorAll("[data-compare]").forEach(input => {
    const update = () => {
      input.closest(".comparison").style.setProperty("--position", input.value+"%");
      input.setAttribute("aria-valuetext",input.value+"% 旧照");
    };
    input.addEventListener("input",update);
    update();
  });
  const chapters = [...document.querySelectorAll("[data-chapter-nav] a")];
  if(chapters.length && "IntersectionObserver" in window){
    const observer=new IntersectionObserver(entries=>entries.forEach(entry=>{
      if(!entry.isIntersecting)return;
      chapters.forEach(link=>{
        if(link.hash==="#"+entry.target.id)link.setAttribute("aria-current","location");
        else link.removeAttribute("aria-current");
      });
    }),{rootMargin:"-12% 0px -65% 0px"});
    chapters.forEach(link=>{const chapter=document.getElementById(link.hash.slice(1));if(chapter)observer.observe(chapter)});
  }
  document.querySelectorAll("[data-event]").forEach(detail=>{
    detail.addEventListener("toggle",()=>{
      if(detail.open && !reduced && detail.animate){
        const pane=detail.querySelector(".event-detail");
        pane?.animate([{opacity:0,transform:"translateY(-3px)"},{opacity:1,transform:"translateY(0)"}],{duration:165,easing:"ease-out"});
      }
    });
  });
  const token = document.querySelector('meta[name="csrf-token"]')?.content;
  const header = document.querySelector('meta[name="csrf-header"]')?.content;
  const headers = {Accept:"application/json"};
  if (header && token) headers[header] = token;
  const request = async (url, values) => {
    const response = await fetch(url,{method:"POST",headers,body:new URLSearchParams(values)});
    if (response.status === 401 || response.status === 403 || response.redirected)
      throw Error("登录状态已过期，请重新登录后再试。");
    const body = await response.json();
    if (!response.ok) throw Error(body.message || "请求失败，请稍后重试。");
    return body;
  };
  const dialog = document.getElementById("lightbox");
  const triggers = [...document.querySelectorAll("[data-lightbox]")];
  if (dialog && triggers.length) {
    const image = dialog.querySelector("img");
    const zoom = dialog.querySelector("[data-light-zoom]");
    const title = dialog.querySelector(".light-caption strong");
    const credit = dialog.querySelector(".light-caption span");
    const story = dialog.querySelector("[data-light-story]");
    const source = dialog.querySelector("[data-light-source]");
    const position = dialog.querySelector("[data-light-position]");
    const area = dialog.querySelector(".light-image-area");
    const prev=dialog.querySelector("[data-light-prev]"), next=dialog.querySelector("[data-light-next]");
    prev.hidden=next.hidden=triggers.length<2;
    const lightSave=dialog.querySelector("[data-light-save]");
    const lightFeedback=dialog.querySelector("[data-light-feedback]");
    let touchX=null, currentRequest=0;
    const reflect=(button,selected)=>{
      button.setAttribute("aria-pressed",String(selected));
      button.textContent=selected?"已收藏":"收藏";
    };
    const favoriteUrl=()=>"/api/me/favorites/"+encodeURIComponent(new URL(story.href).pathname.split("/").at(-1));
    const syncFavorite=async()=>{
      if(!lightSave)return;
      const stamp=++currentRequest;
      lightFeedback.textContent="";
      lightSave.disabled=true;
      lightSave.textContent="读取收藏…";
      try{
        const res=await fetch(favoriteUrl(),{headers:{Accept:"application/json"},cache:"no-store"});
        if(!res.ok || res.redirected)throw Error("请重新登录后收藏。");
        const data=await res.json();
        if(stamp!==currentRequest)return;
        reflect(lightSave,data.selected);
        lightSave.disabled=false;
      }catch(error){
        if(stamp!==currentRequest)return;
        lightSave.textContent="收藏";
        lightFeedback.textContent=error.message;
      }
    };
    lightSave?.addEventListener("click",async()=>{
      const stamp=currentRequest,url=favoriteUrl();
      lightSave.disabled=true;
      try{
        const data=await request(url,{selected:lightSave.getAttribute("aria-pressed")!=="true"});
        const attached=document.querySelector("[data-favorite]");
        if(attached?.dataset.url===url)reflect(attached,data.selected);
        if(stamp!==currentRequest)return;
        reflect(lightSave,data.selected);
        lightFeedback.textContent=data.selected?"已加入我的收藏。":"已取消收藏。";
      }catch(error){
        if(stamp===currentRequest)lightFeedback.textContent=error.message;
      }finally{if(stamp===currentRequest)lightSave.disabled=false;}
    });
    let active = 0;
    const load = (index) => {
      active = (index + triggers.length) % triggers.length;
      const data = triggers[active].dataset;
      dialog.classList.remove("zoomed");
      zoom.setAttribute("aria-pressed","false");
      zoom.textContent = "放大";
      image.src = data.src;
      image.alt = data.title;
      title.textContent = data.title;
      credit.textContent = data.credit;
      story.href = data.story+"#participate";
      source.hidden = !data.source;
      if(data.source)source.href = data.source;
      position.textContent=(active+1)+" / "+triggers.length;
      area.scrollTo(0,0);
      syncFavorite();
    };
    triggers.forEach((trigger, index) => trigger.addEventListener("click", (event) => {
      if(event.metaKey || event.ctrlKey || event.shiftKey || event.altKey)return;
      event.preventDefault();
      load(index);
      dialog.showModal();
    }));
    dialog.querySelector("[data-light-close]").addEventListener("click", () => dialog.close());
    dialog.querySelector("[data-light-prev]").addEventListener("click", () => load(active - 1));
    dialog.querySelector("[data-light-next]").addEventListener("click", () => load(active + 1));
    zoom.addEventListener("click", () => {
      const enabled = dialog.classList.toggle("zoomed");
      zoom.setAttribute("aria-pressed",String(enabled));
      zoom.textContent = enabled ? "还原" : "放大";
    });
    area.addEventListener("touchstart",event=>{touchX=event.changedTouches[0].clientX},{passive:true});
    area.addEventListener("touchend",event=>{
      if(touchX===null || dialog.classList.contains("zoomed"))return;
      const dx=event.changedTouches[0].clientX-touchX;
      touchX=null;
      if(Math.abs(dx)>55 && triggers.length>1)load(active+(dx>0?-1:1));
    },{passive:true});
    dialog.addEventListener("keydown", event => {
      if (!dialog.classList.contains("zoomed") && (event.key === "ArrowLeft" || event.key === "ArrowRight")) {
        event.preventDefault();
        load(active + (event.key === "ArrowLeft" ? -1 : 1));
      }
    });
  }

  const favorite = document.querySelector("[data-favorite]");
  favorite?.addEventListener("click", async () => {
    const feedback = document.querySelector("[data-favorite-status]");
    favorite.disabled = true;
    try {
      const data = await request(favorite.dataset.url,{selected:favorite.getAttribute("aria-pressed") !== "true"});
      favorite.setAttribute("aria-pressed",String(data.selected));
      favorite.textContent = data.selected ? "已收藏" : "收藏";
      feedback.textContent = data.selected ? "已加入我的收藏。" : "已取消收藏。";
    } catch (error) {
      feedback.textContent = error instanceof SyntaxError ? "请求失败，请稍后重试。" : error.message;
    } finally { favorite.disabled = false; }
  });
  const form = document.querySelector("[data-comment]");
  form?.addEventListener("submit", async (event) => {
    event.preventDefault();
    const feedback = form.querySelector(".feedback");
    const button = form.querySelector("button");
    button.disabled = true;
    try {
      const data = await request(form.action,{body:form.elements.body.value});
      form.reset();
      feedback.textContent = data.message;
    } catch (error) {
      feedback.textContent = error instanceof SyntaxError ? "请求失败，请稍后重试。" : error.message;
    } finally { button.disabled = false; }
  });
})();




const readingToc = document.querySelector('[data-reading-toc]');
if (readingToc) {
  const wideReader = window.matchMedia('(min-width: 761px)');
  const setReadingToc = () => { readingToc.open = wideReader.matches; };
  setReadingToc();
  wideReader.addEventListener('change', setReadingToc);
  readingToc.addEventListener('click', (event) => {
    if (!wideReader.matches && event.target.closest('a')) readingToc.open = false;
  });
}
