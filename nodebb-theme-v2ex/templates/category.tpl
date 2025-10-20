<div class="v2ex-topic-header">
  <div class="v2ex-topic-header__title">{category.name}</div>
  <div class="v2ex-topic-header__meta">
    <!-- IF category.description -->
    <span>{category.description}</span>
    <!-- ENDIF category.description -->
    <!-- IF category.topic_count -->
    <span>{category.topic_count} 个主题</span>
    <!-- ELSE -->
    <span>{category.totalTopicCount} 个主题</span>
    <!-- ENDIF category.topic_count -->
    <!-- IF category.post_count -->
    <span>{category.post_count} 条回复</span>
    <!-- ELSE -->
    <span>{category.totalPostCount} 条回复</span>
    <!-- ENDIF category.post_count -->
  </div>
</div>

<div class="v2ex-panel">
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
            <!-- IF topics.user -->
            <span><a href="{config.relative_path}/user/{topics.user.userslug}">{topics.user.username}</a></span>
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
      <li class="topic-list__empty">这个节点暂时没有主题。</li>
      <!-- ENDIF !topics.length -->
    </ul>
  </div>
</div>

<!-- IMPORT partials/pagination.tpl -->
