class User < ApplicationRecord
  has_many :posts,
           foreign_key: :creator_id,
           class_name: "Post",
           inverse_of: :creator,
           dependent: :destroy
end
