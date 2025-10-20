<div class="v2ex-topic-header">
  <div class="v2ex-topic-header__title">{topic.title}</div>
  <div class="v2ex-topic-header__meta">
    <!-- IF topic.category -->
    <a class="topic-list__node" href="{config.relative_path}/category/{topic.category.slug}">{topic.category.name}</a>
    <!-- ENDIF topic.category -->
    <!-- IF topic.user -->
    <span><a href="{config.relative_path}/user/{topic.user.userslug}">{topic.user.username}</a></span>
    <!-- ENDIF topic.user -->
    <!-- IF topic.timestampISO -->
    <time datetime="{topic.timestampISO}" class="timeago">{topic.timestampISO}</time>
    <!-- ELSE -->
    <span>{topic.relativeTime}</span>
    <!-- ENDIF topic.timestampISO -->
    <span>{topic.postcount} 条回复</span>
    <!-- IF topic.tags -->
    <!-- BEGIN topic.tags -->
    <span class="tag">{topic.tags.value}</span>
    <!-- END topic.tags -->
    <!-- ENDIF topic.tags -->
  </div>
</div>

<div class="post-stream">
  <!-- BEGIN posts -->
  <article class="v2ex-post" data-index="{posts.index}">
    <div class="v2ex-post__avatar">
      <!-- IF posts.user -->
        <!-- IF posts.user.picture -->
        <img src="{posts.user.picture}" alt="{posts.user.username}">
        <!-- ELSE -->
        <span class="avatar avatar-placeholder">{posts.user.username}</span>
        <!-- ENDIF posts.user.picture -->
      <!-- ELSE -->
      <span class="avatar avatar-placeholder">?</span>
      <!-- ENDIF posts.user -->
    </div>
    <div class="v2ex-post__body">
      <div class="v2ex-post__meta">
        <a href="{config.relative_path}/user/{posts.user.userslug}">{posts.user.username}</a>
        <!-- IF posts.timestampISO -->
        <time datetime="{posts.timestampISO}" class="timeago">{posts.timestampISO}</time>
        <!-- ELSE -->
        <span>{posts.relativeTime}</span>
        <!-- ENDIF posts.timestampISO -->
        <span># {posts.index}</span>
        <!-- IF posts.editUser.username -->
        <span class="text-muted">最后由 <a href="{config.relative_path}/user/{posts.editUser.userslug}">{posts.editUser.username}</a> 于 <time datetime="{posts.editedISO}" class="timeago">{posts.editedISO}</time> 编辑</span>
        <!-- ENDIF posts.editUser.username -->
      </div>
      <div class="v2ex-post__content">
        {posts.content}
      </div>
      <div class="v2ex-post__actions">
        <!-- IMPORT partials/topic/post-menu.tpl -->
      </div>
    </div>
  </article>
  <!-- END posts -->
</div>

<!-- IMPORT partials/topic/reply-editor.tpl -->
