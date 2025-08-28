# frozen_string_literal: true
require_relative '../base_query_with_payload' # ensure base class is loaded

module Gql
  module Queries
    module Tickets
      class Today < BaseQueryWithPayload
        type Types::TicketType.connection_type, null: false
        description "Returns tickets created today"

        def resolve
          start_of_day = Time.zone.now.beginning_of_day
          ::Ticket.where("created_at >= ?", start_of_day).order(created_at: :desc)
        end
      end
    end
  end
end
