#!/usr/bin/env ruby
# frozen_string_literal: true

# 実行方法: bin/rails runner script/association_loading_demo.rb
# 本スクリプトでは ActiveRecord の関連読み込み戦略をベンチマーク付きで比較します。
#   1. N+1（何も指定しない）
#   2. includes
#   3. preload
#   4. eager_load
#   5. ネスト付き includes

require 'benchmark'

# SQL ログを標準出力に表示
ActiveRecord::Base.logger = Logger.new($stdout)
ActiveRecord::Base.logger.level = Logger::DEBUG

puts '===== Association Loading Demo ====='

# ブロックを実行して所要時間を表示するヘルパ
def run(title)
  puts "\n=== #{title} ==="
  time = Benchmark.realtime { yield }
  puts "-> 完了: #{time.round(4)} 秒"
end

# # ケース 1: N+1（各 Book ごとに author を参照）
# run('N+1 (no eager loading)') do
#   Book.all.each { |book| book.author.name }
# end

# ケース 2: includes
# run('includes(:author)') do
#   Book.includes(:author).each { |book| book.author.name }
# end

# # ケース 3: includes(:author, :reviews)
# run('includes(:author, :reviews)') do
#   Book.includes(:author, :reviews).each { |book| [book.author.name, book.reviews.size] }
# end

# ケース 4: includes + where(authors: {...}) → 自動で JOIN に昇格
# run("includes + where(hash) 自動JOIN") do
#   Book.includes(:author).where(authors: { name: 'Author 1' }).each { |b| b.title }
# end

# # ケース 3: preload
# run('preload(:author)') do
#   Book.preload(:author).each { |book| book.author.name }
# end

# ケース 4: eager_load
# run('eager_load(:author)') do
#   Book.eager_load(:author).each { |book| book.author.name }
# end



# ケース 7: includes + where(文字列) + references → 手動 JOIN
# run("includes + where(string) + references") do
#   Book.includes(:author).where('authors.name LIKE ?', 'Author%').references(:author).each { |book| book.title }
# end

# # ケース 8: includes + order + references → ソートのために JOIN
# run("includes + order + references") do
#   Book.includes(:author).order('authors.created_at DESC').references(:author).each { |book| book.title }
# end

# # ケース 9: joins(:author) だけ → JOIN はするが eager load しない
# run('joins(:author) (JOIN only)') do
#   Book.joins(:author).each { |book| book.author.name }
# end

# # ケース 10: left_joins(:author) → LEFT JOIN だが eager load しない
# run('left_joins(:author)') do
#   Book.left_joins(:author).each { |book| book.author.name }
# end

# ケース 11: load_async + includes(:author, :reviews) と重いCPU処理を並列実行（Rails 7+）
# run('load_async + heavy CPU task') do
#   books = Book.includes(:author, :reviews).load_async

#   total = 0
#   1_000_000.times do |i|
#     total += i
#     puts "[CPU] processed #{i} iterations" if (i % 100_000).zero?
#   end

#   books.each { |book| "#{book.title} - #{book.author.name} (#{book.reviews.size})" }
# end

# # ケース 12: includes + joins 同一モデル指定 → eager load & 内部 JOIN 両立
# run('includes(:author).joins(:author)') do
#   Book.includes(:author).joins(:author).each { |book| [book.author.name, book.title] }
# end

# # ケース 13: includes + left_joins 同一モデル指定 → eager load & LEFT JOIN
# run('includes(:author).left_joins(:author)') do
#   Book.includes(:author).left_joins(:author).each { |b| [b.author&.name, b.title] }
# end

# run('includes(:author).references(:author).where("authors.name = ?", "太郎")') do
#   Book.includes(:author).references(:authors).where("authors.name = ?", "太郎").each { |b| b.title }
# end

# run('includes(:author).references(:author).joins(:author)where("authors.name = ?", "太郎")') do
#   Book.joins(:author).includes(:author).references(:authors).where("authors.name = ?", "太郎").each { |b| b.title }
# end

# run('includes(:author).references(:author).where("authors.name = ?", "太郎")') do
#   Book.includes(:author).order("authors.name DESC").each { |b| b.title }
#   # Book.includes(:author).where(authors: {name: "太郎"}).each { |b| b.title }
# end

# run('includes(:author).references(:author).where("authors.name = ?", "太郎")') do
#   Book.includes(:author).where(authors: { name: 'Author 1' }).each { |book| book.title }
# end

run('確認用') do
  # Book.includes(:author).where(authors: {name: "太郎"}).each { |book| book.title }
  # Book.includes(:author).order("authors.name DESC").each { |book| book.title }
  Book.includes(:author).where("authors.name LIKE ?", "%Author%").each { |book| book.title }
end
