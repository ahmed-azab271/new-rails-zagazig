# This file ensures the existence of records required to run the application in every environment.
# The code here is idempotent so it can be executed at any point in every environment.

users = [
  { name: "Alice Creator", email: "alice@example.com" },
  { name: "Bob Creator", email: "bob@example.com" },
  { name: "Carol Creator", email: "carol@example.com" }
].map do |attributes|
  User.find_or_create_by!(email: attributes[:email]) do |user|
    user.name = attributes[:name]
  end
end

editors = [
  { name: "Eve Editor", email: "eve@example.com" },
  { name: "Frank Editor", email: "frank@example.com" },
  { name: "Grace Editor", email: "grace@example.com" }
].map do |attributes|
  Editor.find_or_create_by!(email: attributes[:email]) do |editor|
    editor.name = attributes[:name]
  end
end

posts = [
  { title: "Welcome to Rails", body: "This is the first post created by Alice.", creator: users[0] },
  { title: "Second Post", body: "Bob shares a follow-up post.", creator: users[1] },
  { title: "Third Post", body: "Carol writes a post to complete the sample data.", creator: users[2] }
].map do |attributes|
  Post.find_or_create_by!(title: attributes[:title], creator: attributes[:creator]) do |post|
    post.body = attributes[:body]
  end
end

PostEditor.find_or_create_by!(post: posts[0], editor: editors[0])
PostEditor.find_or_create_by!(post: posts[0], editor: editors[1])
PostEditor.find_or_create_by!(post: posts[1], editor: editors[1])
PostEditor.find_or_create_by!(post: posts[1], editor: editors[2])
PostEditor.find_or_create_by!(post: posts[2], editor: editors[0])
PostEditor.find_or_create_by!(post: posts[2], editor: editors[2])
