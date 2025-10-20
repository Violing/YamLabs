<!-- IMPORT partials/header.tpl -->
<main class="v2ex-layout topic-view" id="content">
  <div class="container v2ex-grid">
    <article class="topic-detail">
      <header class="topic-head">
        <div class="topic-meta">
          <a class="topic-node" href="{config.relative_path}/category/{topic.category.slug}">{topic.category.name}</a>
          <h1 class="topic-title">{topic.title}</h1>
          <div class="topic-info">
            <a class="topic-author" href="{config.relative_path}/user/{topic.user.userslug}">
              <img class="avatar" src="{topic.user.picture}" alt="{topic.user.username}" loading="lazy">
              <span>{topic.user.username}</span>
            </a>
            <span class="bullet">•</span>
            <time datetime="{topic.timestampISO}">{topic.relativeTime}</time>
            <span class="bullet">•</span>
            <span>{topic.postcount} 回复</span>
          </div>
        </div>
        <!-- IF loggedIn -->
        <div class="topic-actions">
          <button class="btn btn-primary" component="topic/reply">回复</button>
          <button class="btn btn-ghost" component="topic/watch" data-tid="{topic.tid}">
            <!-- IF topic.isFollowing -->取消收藏<!-- ELSE -->收藏主题<!-- ENDIF topic.isFollowing -->
          </button>
        </div>
        <!-- ENDIF loggedIn -->
      </header>

      <div class="post-stream" component="topic" data-tid="{topic.tid}">
        <!-- IMPORT partials/posts_list.tpl -->
      </div>
    </article>

    <aside class="v2ex-sidebar">
      <section class="panel panel-default">
        <div class="panel-header">主题信息</div>
        <div class="panel-body">
          <dl class="topic-stats">
            <div>
              <dt>浏览</dt>
              <dd>{topic.viewcount}</dd>
            </div>
            <div>
              <dt>收藏</dt>
              <dd>{topic.bookmarkcount}</dd>
            </div>
            <div>
              <dt>最后回复</dt>
              <dd>
                <!-- IF topic.lastposttimeISO -->
                {topic.lastposttimeISO}
                <!-- ELSE -->
                {topic.relativeTime}
                <!-- ENDIF topic.lastposttimeISO -->
              </dd>
            </div>
          </dl>
        </div>
      </section>

      <!-- IF widgets.sidebar -->
      <!-- BEGIN widgets.sidebar -->
      {widgets.sidebar.html}
      <!-- END widgets.sidebar -->
      <!-- ENDIF widgets.sidebar -->
    </aside>
  </div>
</main>
<!-- IMPORT partials/footer.tpl -->
