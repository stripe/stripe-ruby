# frozen_string_literal: true

require "open3"
require "rbconfig"
require "test/unit"

class StripeJsonSerializationTest < Test::Unit::TestCase
  def test_active_support_json
    # ActiveSupport replaces Object#to_json for the whole process.
    output, status = Open3.capture2e(
      RbConfig.ruby,
      "-I", File.expand_path("../../lib", __dir__),
      File.expand_path("active_support_json_serialization.rb", __dir__)
    )
    assert_predicate status, :success?, output
  end
end
