# frozen_string_literal: true

require "spec_helper"

RSpec.describe Trysac::WebhookInbox::Error do
  it "truncates messages to at most 200 characters" do
    err = described_class.new(:invalid_inbox, "x" * 500)
    expect([err.message.length, err.code]).to eq([200, :invalid_inbox])
  end
end
