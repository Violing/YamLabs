<!-- IMPORT partials/header.tpl -->
<main class="v2ex-layout" id="content">
  <div class="container v2ex-grid single-column">
    <div class="v2ex-main">
      <header class="section-heading">
        <h2>社区节点</h2>
        <p class="section-description">按照话题节点浏览内容，灵感来自 V2EX 的节点索引。</p>
      </header>
      <div class="node-groups">
        <!-- BEGIN categories -->
        <section class="node-group">
          <h3 class="node-group-title"><a href="{config.relative_path}/category/{categories.slug}">{categories.name}</a></h3>
          <p class="node-group-description">{categories.description}</p>
          <!-- IF categories.children.length -->
          <ul class="node-list">
            <!-- BEGIN categories.children -->
            <li class="node-list-item">
              <a href="{config.relative_path}/category/{categories.children.slug}">{categories.children.name}</a>
              <span class="node-topic-count">{categories.children.topic_count} 主题</span>
            </li>
            <!-- END categories.children -->
          </ul>
          <!-- ENDIF categories.children.length -->
        </section>
        <!-- END categories -->
      </div>
    </div>
  </div>
</main>
<!-- IMPORT partials/footer.tpl -->
