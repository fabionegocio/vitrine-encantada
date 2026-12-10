<!DOCTYPE html>
<html lang="pt-PT">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Vitrine Encantada</title>
<style>
body{margin:0;font-family:Arial,sans-serif;background:#fffaf8;color:#593c4c}
header{text-align:center;background:#f8e1eb;padding:35px 15px}
h1{font-family:Georgia,serif;font-size:42px;color:#985675;margin:0}
header p{color:#80556a;font-size:18px}
main{max-width:1050px;margin:auto;padding:25px 15px}
h2{text-align:center;color:#985675}
nav{display:flex;justify-content:center;gap:9px;flex-wrap:wrap;margin:25px 0}
button{border:1px solid #d9b2c4;background:white;color:#89516b;border-radius:22px;padding:10px 15px;cursor:pointer}
button.active,button:hover{background:#985675;color:white}
.grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:18px}
.card{background:white;border:1px solid #f0dce5;border-radius:15px;padding:20px;text-align:center;box-shadow:0 3px 12px #0000000a}
.emoji{font-size:48px}
.card h3{color:#985675}
.buy{display:inline-block;background:#985675;color:white;text-decoration:none;padding:11px 20px;border-radius:9px;margin-top:10px}
.buy:hover{background:#75405b}
footer{text-align:center;padding:25px;color:#927c88}
.notice{text-align:center;font-size:12px;color:#806e79;line-height:1.6;margin:30px auto;max-width:750px}
</style>
</head>
<body>
<header>
<h1>Vitrine Encantada</h1>
<p>Achadinhos que valem a pena! ♡</p>
</header>
<main>
<h2>Descobre os nossos achadinhos ✨</h2>
<nav id="filters">
<button class="active" data-cat="Todos">Todos</button>
<button data-cat="Tecnologia">💻 Tecnologia</button>
<button data-cat="Casa">🏡 Casa</button>
<button data-cat="Beleza">💄 Beleza</button>
<button data-cat="Moda">👗 Moda</button>
<button data-cat="Cozinha">🍳 Cozinha</button>
<button data-cat="Brinquedos">🧸 Brinquedos</button>
</nav>
<section class="grid" id="products">
<article class="card" data-cat="Tecnologia">
<div class="emoji">💻</div>
<h3>Computador — Sugestão 1</h3>
<p>Consulta as características e o preço na Amazon.</p>
<a class="buy" href="https://link.amazon/B05MImDPk" target="_blank" rel="noopener">Ver na Amazon</a>
</article>
<article class="card" data-cat="Tecnologia">
<div class="emoji">🖥️</div>
<h3>Computador — Sugestão 2</h3>
<p>Consulta as características e o preço na Amazon.</p>
<a class="buy" href="https://link.amazon/B017dgaaV" target="_blank" rel="noopener">Ver na Amazon</a>
</article>
<article class="card" data-cat="Tecnologia">
<div class="emoji">⌨️</div>
<h3>Computador — Sugestão 3</h3>
<p>Consulta as características e o preço na Amazon.</p>
<a class="buy" href="https://link.amazon/B07m1Qin8" target="_blank" rel="noopener">Ver na Amazon</a>
</article>
</section>
<p class="notice">Alguns links são links de afiliado. A Vitrine Encantada poderá receber uma comissão por compras realizadas através deles, sem custo adicional para ti. Os preços e a disponibilidade são confirmados na Amazon.</p>
</main>
<footer>♡ Vitrine Encantada ♡</footer>
<script>
document.querySelectorAll('#filters button').forEach(button=>{
button.addEventListener('click',()=>{
document.querySelectorAll('#filters button').forEach(b=>b.classList.remove('active'));
button.classList.add('active');
document.querySelectorAll('.card').forEach(card=>{
card.style.display=button.dataset.cat==='Todos'||card.dataset.cat===button.dataset.cat?'block':'none';
});
});
});
</script>
</body>
</html>
