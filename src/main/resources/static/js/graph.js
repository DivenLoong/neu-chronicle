(() => {
  const app = document.getElementById("graph-app");
  if (!app) return;
  const canvas = document.getElementById("graph-canvas");
  const legend = document.getElementById("graph-kinds");
  const status = document.getElementById("graph-status");
  const title = document.getElementById("graph-title");
  const description = document.getElementById("graph-body");
  const type = document.getElementById("graph-label");
  const link = document.getElementById("graph-link");
  const list = document.getElementById("graph-list");
  const search = document.getElementById("graph-query");
  const imageToggle = app.querySelector("[data-include-images]");
  const reduced = matchMedia("(prefers-reduced-motion: reduce)").matches;
  const colors = {event:"#a85b49",person:"#775780",place:"#2f6b62",phase:"#8a661d",artifact:"#2c628e",achievement:"#756c2d",image:"#6b796a"};
  const originButton=app.querySelector("[data-path-start]");
  const output=app.querySelector("[data-path-output]");
  const neighbors=app.querySelector("[data-neighbors]");
  const neighborsEmpty=app.querySelector("[data-neighbors-empty]");
  let chart, data, visible = [], active = null, pathStart = null, path = [];
  const byId=new Map(), adjacency=new Map();
  const clearPath=()=>{pathStart=null;path=[];output.replaceChildren();};
  const nodeLink=n=>{
    const a=document.createElement("a");
    a.href="/story/"+encodeURIComponent(n.slug);a.textContent=n.title;return a;
  };
  const shortest=(start,end)=>{
    const found=new Map([[start,null]]), queue=[start];
    for(let i=0;i<queue.length&&!found.has(end);i++){
      for(const next of adjacency.get(queue[i])||[]){
        if(!found.has(next.to)){found.set(next.to,{id:queue[i],edge:next.edge});queue.push(next.to);}
      }
    }
    if(!found.has(end))return [];
    const steps=[];
    for(let id=end;id!==null;){
      const info=found.get(id);
      steps.unshift({id,edge:info?.edge});id=info?.id??null;
    }
    return steps;
  };
  const renderPath=(target)=>{
    output.replaceChildren();
    path=shortest(pathStart,target);
    if(!path.length){
      const li=document.createElement("li");li.textContent="这两个节点暂无已编目的关联路径。";output.append(li);
      return;
    }
    for(const step of path){
      const li=document.createElement("li");li.append(nodeLink(byId.get(step.id)));
      if(step.edge){
        const evidence=document.createElement("a");evidence.href=step.edge.source_url;
        evidence.target="_blank";evidence.rel="noopener noreferrer";evidence.className="graph-evidence";
        evidence.textContent=step.edge.label+" · 出处";li.append(evidence);
      }
      output.append(li);
    }
  };
  const renderNeighbors=(id)=>{
    neighbors.replaceChildren();
    const links=adjacency.get(id)||[];
    neighborsEmpty.hidden=links.length>0;
    neighborsEmpty.textContent="暂无直接关联。";
    for(const next of links){
      const li=document.createElement("li"), bt=document.createElement("button"), label=document.createElement("small");
      const neighbor=byId.get(next.to);
      bt.type="button";bt.textContent=neighbor.title;
      bt.addEventListener("click",()=>goTo(neighbor));
      label.textContent=next.edge.label;
      li.append(bt,label);neighbors.append(li);
    }
  };
  const kindsOn = new Set(Object.keys(colors).filter(k => k !== "image"));
  const show = (label,name,body,url,linkText) => {
    type.textContent = label;
    title.textContent = name;
    description.textContent = body;
    link.hidden = !url;
    if (url) {
      link.href = url;
      link.textContent = linkText;
      const external = /^https?:\/\//.test(url);
      link.target = external ? "_blank" : "_self";
      link.rel = external ? "noopener noreferrer" : "";
    }
  };
  const select = (node, locate = false) => {
    active = String(node.id);
    show(data.kinds[node.kind],node.title,[node.date_label,node.body].filter(Boolean).join("。"),
      "/story/"+encodeURIComponent(node.slug),"查看档案 ↗");
    originButton.disabled=false;
    renderNeighbors(active);
    if(pathStart)renderPath(active);
    if (!chart) return;
    chart.dispatchAction({type:"downplay",seriesIndex:0});
    const index = visible.findIndex(x=>String(x.id) === active);
    for(const step of path){
      const pathIndex=visible.findIndex(x=>String(x.id)===step.id);
      if(pathIndex>=0)chart.dispatchAction({type:"highlight",seriesIndex:0,dataIndex:pathIndex});
    }
    if (index >= 0) {
      chart.dispatchAction({type:"highlight",seriesIndex:0,dataIndex:index});
      if (locate) chart.dispatchAction({type:"showTip",seriesIndex:0,dataIndex:index});
    }
  };
  const goTo=node=>{
    if (!kindsOn.has(node.kind)) {
      kindsOn.add(node.kind);
      if (node.kind==="image") imageToggle.checked=true;
      legend.querySelector('[data-kind="'+node.kind+'"]')?.setAttribute("aria-pressed","true");
      redraw();
    }
    select(node,true);
  };
  originButton.addEventListener("click",()=>{
    pathStart=active;
    renderPath(active);
    const li=document.createElement("li");
    li.textContent="已设置起点。现在请选择另一个节点。";output.append(li);
  });
  const redraw = () => {
    visible = data.nodes.filter(n=>kindsOn.has(n.kind));
    const ids = new Set(visible.map(n=>String(n.id)));
    const edges = data.edges.filter(e=>ids.has(String(e.from_id)) && ids.has(String(e.to_id)));
    list.replaceChildren();
    for (const node of visible) {
      const row=document.createElement("li"), anchor=document.createElement("a");
      anchor.href="/story/"+encodeURIComponent(node.slug);
      anchor.textContent=node.title;
      row.append(anchor);
      list.append(row);
    }
    status.textContent = visible.length+" 个节点 · "+edges.length+" 条关联";
    if (!chart) return;
    const grouped = Object.keys(colors);
    chart.setOption({
      animation:!reduced,
      tooltip:{trigger:"item",renderMode:"richText",confine:true},
      series:[{
        type:"graph",layout:"force",roam:true,draggable:true,
        force:{repulsion:170,edgeLength:[62,114],gravity:.15,layoutAnimation:!reduced},
        scaleLimit:{min:.45,max:4},label:{show:false,color:"#142820"},
        emphasis:{focus:"adjacency",label:{show:true,fontWeight:700}},
        lineStyle:{opacity:.45,width:1.25,color:"#726a5b"},
        categories:grouped.map(k=>({name:data.kinds[k],itemStyle:{color:colors[k]}})),
        data:visible.map(n=>({id:String(n.id),name:n.title,category:grouped.indexOf(n.kind),
          symbolSize:n.kind==="phase"?30:n.kind==="event"?18:20,slug:n.slug,
          label:{show:n.kind==="phase",position:"right",fontSize:12}})),
        links:edges.map(e=>({source:String(e.from_id),target:String(e.to_id),name:e.label,
          value:e.label,source_title:e.source_title,source_url:e.source_url}))
      }]
    },{notMerge:true});
  };
  fetch("/api/graph",{headers:{Accept:"application/json"}}).then(response => {
    if (!response.ok) throw Error("无法读取关系数据。");
    return response.json();
  }).then(result => {
    data=result;
    data.nodes.forEach(n=>{byId.set(String(n.id),n);adjacency.set(String(n.id),[])});
    data.edges.forEach(edge=>{
      const from=String(edge.from_id),to=String(edge.to_id);
      adjacency.get(from)?.push({to,edge});
      adjacency.get(to)?.push({to:from,edge});
    });
    if (window.echarts) {
      canvas.replaceChildren();
      chart=echarts.init(canvas);
      new ResizeObserver(()=>chart.resize()).observe(canvas);
      chart.on("click",params=>{
        if (params.dataType === "edge") {
          const a=data.nodes.find(x=>String(x.id)===String(params.data.source));
          const b=data.nodes.find(x=>String(x.id)===String(params.data.target));
          show("关系",params.data.name,a?.title+" → "+b?.title+"。出处："+params.data.source_title,
            params.data.source_url,"查阅出处 ↗");
        } else {
          const node=data.nodes.find(n=>String(n.id)===String(params.data.id));
          if (node) select(node);
        }
      });
    } else {
      canvas.querySelector("p").textContent="图形组件暂不可用，可展开下方列表查阅。";
    }
    for (const kind of Object.keys(colors).filter(k=>k!=="image")) {
      const btn=document.createElement("button"),dot=document.createElement("span");
      btn.type="button";
      btn.setAttribute("aria-pressed","true");
      dot.style.backgroundColor=colors[kind];
      btn.append(dot,document.createTextNode(data.kinds[kind]));
      btn.addEventListener("click",()=>{
        if (kindsOn.has(kind)) kindsOn.delete(kind); else kindsOn.add(kind);
        btn.setAttribute("aria-pressed",String(kindsOn.has(kind)));
        redraw();
      });
      btn.dataset.kind=kind;
      legend.append(btn);
    }
    const names=document.getElementById("graph-suggestions");
    data.nodes.forEach(n=>{
      const option=document.createElement("option");
      option.value=n.title;
      names.append(option);
    });
    imageToggle.addEventListener("change",()=>{
      if (imageToggle.checked) kindsOn.add("image"); else kindsOn.delete("image");
      redraw();
    });
    app.querySelector("[data-reset]").addEventListener("click",()=>{
      kindsOn.clear();
      for (const k of Object.keys(colors).filter(k=>k!=="image")) kindsOn.add(k);
      legend.querySelectorAll("button").forEach(btn=>btn.setAttribute("aria-pressed","true"));
      active=null;
      clearPath();
      originButton.disabled=true;
      neighbors.replaceChildren();neighborsEmpty.hidden=false;neighborsEmpty.textContent="选择节点后可查看。";
      imageToggle.checked=false;
      search.value="";
      show("关系详情","从一个节点开始","点击节点或连线，查看史料与出处。");
      redraw();
    });
    document.getElementById("graph-search").addEventListener("submit",e=>{
      e.preventDefault();
      const q=search.value.trim().toLowerCase();
      if (!q) return;
      const node=data.nodes.find(n=>n.title.toLowerCase()===q)||data.nodes.find(n=>n.title.toLowerCase().includes(q));
      if (!node) {
        show("搜索结果","没有匹配节点","试试人物姓名、地点或事件名称。");
        return;
      }
      goTo(node);
    });
    redraw();
  }).catch(error=>{
    canvas.textContent="无法加载图谱，请刷新页面重试。";
    status.textContent=error.message;
  });
})();
