<!-- IMPORT partials/header.tpl -->
<main class="v2ex-layout" id="content">
  <section class="v2ex-hero">
    <div class="container">
      <div class="hero-meta">
        <h1 class="hero-title">{config.siteTitle}</h1>
        <p class="hero-subtitle">{config.siteDescription}</p>
      </div>
      <div class="hero-actions">
        <!-- IF !loggedIn -->
        <a class="btn btn-primary" href="{config.relative_path}/register">立即加入</a>
        <a class="btn btn-ghost" href="{config.relative_path}/login">已有账号？登录</a>
        <!-- ELSE -->
        <a class="btn btn-primary" href="{config.relative_path}/compose">发布新主题</a>
        <a class="btn btn-ghost" href="{config.relative_path}/unread">查看未读</a>
        <!-- ENDIF !loggedIn -->
      </div>
    </div>
  </section>

  <div class="container v2ex-grid">
    <div class="v2ex-main">
      <header class="section-heading">
        <h2>最新主题</h2>
        <div class="heading-actions">
          <a href="{config.relative_path}/recent">更多</a>
        </div>
      </header>
      <!-- IMPORT partials/topic-list.tpl -->
    </div>

    <aside class="v2ex-sidebar">
      <!-- IMPORT partials/sidebar.tpl -->
    </aside>
  </div>
</main>
<!-- IMPORT partials/footer.tpl -->
