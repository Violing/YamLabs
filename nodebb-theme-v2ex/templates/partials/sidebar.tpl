<section class="panel panel-default user-panel">
  <!-- IF loggedIn -->
  <div class="panel-body user-summary">
    <a class="avatar" href="{config.relative_path}/user/{user.userslug}">
      <img src="{user.picture}" alt="{user.username}" loading="lazy">
    </a>
    <div class="user-meta">
      <a class="user-name" href="{config.relative_path}/user/{user.userslug}">{user.username}</a>
      <p class="user-credits">积分 {user.reputation}</p>
      <a class="btn btn-primary btn-block" href="{config.relative_path}/compose">创建新主题</a>
    </div>
  </div>
  <!-- ELSE -->
  <div class="panel-body guest-summary">
    <h3>加入社区</h3>
    <p>注册成为会员即可参与讨论、收藏主题、关注节点。</p>
    <a class="btn btn-primary btn-block" href="{config.relative_path}/register">立即注册</a>
    <a class="btn btn-ghost btn-block" href="{config.relative_path}/login">登录</a>
  </div>
  <!-- ENDIF loggedIn -->
</section>

<section class="panel panel-default">
  <div class="panel-header">今日热议主题</div>
  <div class="panel-body">
    <ol class="hot-topics">
      <!-- IF popularTopics.length -->
      <!-- BEGIN popularTopics -->
      <li>
        <a href="{config.relative_path}/topic/{popularTopics.slug}">{popularTopics.title}</a>
        <span class="hot-replies">{popularTopics.postcount} 回复</span>
      </li>
      <!-- END popularTopics -->
      <!-- ELSE -->
      <li class="empty">暂无热门主题，稍后再来看看。</li>
      <!-- ENDIF popularTopics.length -->
    </ol>
  </div>
</section>

<section class="panel panel-default">
  <div class="panel-header">热门节点</div>
  <div class="panel-body">
    <ul class="hot-nodes">
      <!-- IF popularTags.length -->
      <!-- BEGIN popularTags -->
      <li>
        <a href="{config.relative_path}/tags/{popularTags.value}">{popularTags.value}</a>
      </li>
      <!-- END popularTags -->
      <!-- ELSE -->
      <li class="empty">暂无热门节点</li>
      <!-- ENDIF popularTags.length -->
    </ul>
  </div>
</section>

<!-- IF widgets.sidebar -->
<!-- BEGIN widgets.sidebar -->
{widgets.sidebar.html}
<!-- END widgets.sidebar -->
<!-- ENDIF widgets.sidebar -->
