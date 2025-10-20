<div class="v2ex-panel">
  <div class="v2ex-panel__header">最新主题</div>
  <div class="v2ex-panel__body">
    <ul class="topic-list">
      <!-- BEGIN topics -->
      <li class="topic-list__item">
        <div class="topic-list__avatar">
          <!-- IF topics.user -->
            <!-- IF topics.user.picture -->
            <img src="{topics.user.picture}" alt="{topics.user.username}">
            <!-- ELSE -->
            <span class="avatar avatar-placeholder">{topics.user.username}</span>
            <!-- ENDIF topics.user.picture -->
          <!-- ELSE -->
          <span class="avatar avatar-placeholder">?</span>
          <!-- ENDIF topics.user -->
        </div>
        <div class="topic-list__title">
          <a href="{config.relative_path}/topic/{topics.slug}">{topics.title}</a>
          <div class="topic-list__meta">
            <!-- IF topics.category -->
            <a class="topic-list__node" href="{config.relative_path}/category/{topics.category.slug}">{topics.category.name}</a>
            <!-- ENDIF topics.category -->
            <!-- IF topics.user -->
            <span>
              <a href="{config.relative_path}/user/{topics.user.userslug}">{topics.user.username}</a>
            </span>
            <!-- ENDIF topics.user -->
            <!-- IF topics.teaser && topics.teaser.timestampISO -->
            <time datetime="{topics.teaser.timestampISO}" class="timeago">{topics.teaser.timestampISO}</time>
            <!-- ELSEIF topics.timestampISO -->
            <time datetime="{topics.timestampISO}" class="timeago">{topics.timestampISO}</time>
            <!-- ELSE -->
            <span>{topics.relativeTime}</span>
            <!-- ENDIF topics.teaser && topics.teaser.timestampISO -->
          </div>
        </div>
        <div class="topic-list__stats">
          <span class="topic-list__replies">{topics.postcount}</span>
        </div>
      </li>
      <!-- END topics -->
      <!-- IF !topics.length -->
      <li class="topic-list__empty">暂时没有主题。</li>
      <!-- ENDIF !topics.length -->
    </ul>
  </div>
</div>

<div class="v2ex-panel">
  <div class="v2ex-panel__header">节点导航</div>
  <div class="v2ex-panel__body">
    <div class="node-grid">
      <!-- BEGIN categories -->
      <a class="node-grid__item" href="{config.relative_path}/category/{categories.slug}">
        <div class="node-grid__name">{categories.name}</div>
        <!-- IF categories.description -->
        <div class="node-grid__meta">{categories.description}</div>
        <!-- ELSE -->
        <div class="node-grid__meta">
          <!-- IF categories.topic_count -->
          {categories.topic_count} 个主题
          <!-- IF categories.post_count -->
          · {categories.post_count} 条回复
          <!-- ENDIF categories.post_count -->
          <!-- ELSE -->
          {categories.totalTopicCount} 个主题
          <!-- IF categories.totalPostCount -->
          · {categories.totalPostCount} 条回复
          <!-- ENDIF categories.totalPostCount -->
          <!-- ENDIF categories.topic_count -->
        </div>
        <!-- ENDIF categories.description -->
      </a>
      <!-- END categories -->
    </div>
  </div>
</div>
