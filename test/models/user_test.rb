# == Schema Information
#
# Table name: users
#
#  id              :integer          not null, primary key
#  email_address   :string           not null
#  password_digest :string           not null
#  username        :string
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#
# Indexes
#
#  index_users_on_email_address  (email_address) UNIQUE
#
require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "downcases and strips email_address" do
    user = User.new(email_address: " DOWNCASED@EXAMPLE.COM ")
    assert_equal("downcased@example.com", user.email_address)
  end

  test "requires username" do
    user = User.new(email_address: "new@example.com", password: "password", password_confirmation: "password")

    assert_not user.valid?
    assert_includes user.errors[:username], "can't be blank"
  end

  test "rejects invalid username format" do
    user = User.new(
      username: "bad name",
      email_address: "new@example.com",
      password: "password",
      password_confirmation: "password"
    )

    assert_not user.valid?
    assert_includes user.errors[:username], "only allows letters, numbers, and underscores"
  end

  test "rejects invalid username format [blank]" do
    user = User.new(
      username: "",
      email_address: "new@example.com",
      password: "password",
      password_confirmation: "password"
    )

    assert_not user.valid?
    assert_includes user.errors[:username], "only allows letters, numbers, and underscores"
  end
end
