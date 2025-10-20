<a class="user-toggle" href="{config.relative_path}/user/{user.userslug}">
  <img src="{user.picture}" alt="{user.username}" loading="lazy">
  <span class="user-name">{user.username}</span>
</a>
<ul class="user-menu-list" component="header/usercontrol">
  <li><a href="{config.relative_path}/user/{user.userslug}">个人主页</a></li>
  <li><a href="{config.relative_path}/user/{user.userslug}/settings">设置</a></li>
  <li><a href="{config.relative_path}/chats">私信</a></li>
  <li class="divider" role="separator"></li>
  <li><a component="user/logout" href="{config.relative_path}/logout">退出</a></li>
</ul>
