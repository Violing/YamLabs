<div class="topic-list" component="topic/recent">
  <!-- IF topics.length -->
  <!-- BEGIN topics -->
  <article class="topic-card {topics.status}">
    <div class="topic-avatar">
      <a href="{config.relative_path}/user/{topics.user.userslug}" title="{topics.user.username}">
        <img src="{topics.user.picture}" alt="{topics.user.username}" loading="lazy">
      </a>
    </div>
    <div class="topic-content">
      <h3 class="topic-title">
        <a href="{config.relative_path}/topic/{topics.slug}">{topics.title}</a>
      </h3>
      <div class="topic-meta">
        <a class="topic-node" href="{config.relative_path}/category/{topics.category.slug}">{topics.category.name}</a>
        <span class="bullet">•</span>
        <a class="topic-author" href="{config.relative_path}/user/{topics.user.userslug}">{topics.user.username}</a>
        <span class="bullet">•</span>
        <time datetime="{topics.timestampISO}">{topics.relativeTime}</time>
        <!-- IF topics.teaser -->
        <span class="bullet">•</span>
        <a class="topic-last-reply" href="{config.relative_path}/user/{topics.teaser.user.userslug}">
          {topics.teaser.user.username}
        </a>
        <span class="topic-last-reply-time">{topics.teaser.relativeTime}</span>
        <!-- ENDIF topics.teaser -->
      </div>
      <!-- IF topics.tags.length -->
      <ul class="topic-tags">
        <!-- BEGIN topics.tags -->
        <li><a href="{config.relative_path}/tags/{topics.tags.value}">#{topics.tags.value}</a></li>
        <!-- END topics.tags -->
      </ul>
      <!-- ENDIF topics.tags.length -->
    </div>
    <div class="topic-stats">
      <span class="topic-replies">{topics.postcount}</span>
      <small>回复</small>
    </div>
  </article>
  <!-- END topics -->
  <!-- ELSE -->
  <div class="empty-state">
    <p>这里还没有主题，快来发布第一个话题。</p>
  </div>
  <!-- ENDIF topics.length -->
</div>
