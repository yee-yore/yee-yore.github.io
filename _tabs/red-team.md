---
layout: page
title: Red Team
icon: fas fa-user-secret
order: 1
excerpt: Red Team categories and posts
---

{% assign posts = site.categories["Red Team"] %}
{% assign groups = posts | group_by_exp: "p", "p.categories[1] | default: 'Etc'" %}
{% assign category_names = groups | map: "name" %}
{% assign declared_children = site.data.category_children["Red Team"] %}
{% assign category_names = category_names | concat: declared_children | uniq %}
{% for name in category_names %}
{% capture category_url %}/categories/{{ name | slugify | url_encode }}/{% endcapture %}
### [{{ name }}]({{ category_url | relative_url }})

{% assign category_posts = posts | where_exp: "p", "p.categories contains name" %}
{% if name == 'Etc' %}
{% assign category_posts = posts | where_exp: "p", "p.categories[1] == nil" %}
{% endif %}
{% for post in category_posts %}
- [{{ post.title }}]({{ post.url | relative_url }}) <small>{{ post.date | date: "%Y-%m-%d" }}</small>
{% else %}
아직 작성된 글이 없습니다.
{% endfor %}

{% endfor %}
