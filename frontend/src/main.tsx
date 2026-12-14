import React from "react";
import { createRoot } from "react-dom/client";
import "./style.css";

function App() {
  return <main className="shell">
    <header><span className="mark">M</span><span>UPWARD MIST</span><span className="status">BLUEPRINT · P0</span></header>
    <section className="hero">
      <p className="eyebrow">THINKING, TOGETHER</p>
      <h1>让模糊的想法，<br/><em>逐渐拥有形状。</em></h1>
      <p className="intro">从一个念头开始。由你决定方向，让不同 AI 视角协助探索、验证与创造。</p>
      <textarea placeholder="此处是思考入口原型。写下一个问题，或写下你还说不清楚的感觉……" />
      <button disabled>开始探索（P1 待实现）</button>
      <p className="note">当前为界面骨架，尚未连接真实账号、数据库或 AI 模型。</p>
    </section>
    <section className="principles">
      <article><b>01</b><h3>多方讨论</h3><p>让不同视角独立分析、相互质疑。</p></article>
      <article><b>02</b><h3>由你决定</h3><p>AI 提供选项，不替你做最终决定。</p></article>
      <article><b>03</b><h3>自由选择模型</h3><p>不把协作锁定在单一供应商。</p></article>
      <article><b>04</b><h3>逐次授权</h3><p>每次外部发送前，都由你明确确认。</p></article>
    </section>
  </main>;
}
createRoot(document.getElementById("root")!).render(<React.StrictMode><App /></React.StrictMode>);
