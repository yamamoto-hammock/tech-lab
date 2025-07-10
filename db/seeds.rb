# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# ======== デモ用大量データ ========
# 既存データを一旦削除
Review.delete_all
Book.delete_all
Author.delete_all

# PK シーケンスのリセット（PostgreSQL）
if ActiveRecord::Base.connection.respond_to?(:reset_pk_sequence!)
  %w[authors books reviews].each do |table|
    ActiveRecord::Base.connection.reset_pk_sequence!(table)
  end
end

puts 'Creating large demo dataset...'

AUTHOR_COUNT = 10  # reduced dataset size per user request
BOOKS_PER_AUTHOR = 3
REVIEWS_PER_BOOK = 3

AUTHOR_COUNT.times do |i|
  author = Author.create!(name: "Author #{i + 1}")
  BOOKS_PER_AUTHOR.times do |j|
    book = author.books.create!(title: "Book #{j + 1} of #{author.name}")
    REVIEWS_PER_BOOK.times do |k|
      book.reviews.create!(body: "Review #{k + 1} for #{book.title}")
    end
  end
end

puts "Seed finished: #{Author.count} authors, #{Book.count} books, #{Review.count} reviews created."
