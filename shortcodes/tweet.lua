return {
  tweet = function(args)
    local url = pandoc.utils.stringify(args[1])
    local user, id = url:match("^https://x%.com/([%w_]+)/status/(%d+)$")
    if not user then
      error("Expected an X post URL like https://x.com/user/status/123")
    end
    return pandoc.RawBlock("html", ([[
<blockquote class="twitter-tweet" data-align="center" data-dnt="true">
  <a href="https://twitter.com/%s/status/%s">View @%s’s post on X</a>
</blockquote>
<script async src="https://platform.twitter.com/widgets.js"></script>
]]):format(user, id, user))
  end
}
