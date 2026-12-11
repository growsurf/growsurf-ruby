# frozen_string_literal: true

module GrowsurfRuby
  module Models
    # @see GrowsurfRuby::Resources::Campaign#list_payouts
    class ParticipantPayoutList < GrowsurfRuby::Internal::Type::BaseModel
      # @!attribute limit
      #
      #   @return [Integer]
      required :limit, Integer

      # @!attribute next_id
      #
      #   @return [String, nil]
      required :next_id, String, api_name: :nextId, nil?: true

      # @!attribute payouts
      #
      #   @return [Array<GrowsurfRuby::Models::ParticipantPayoutList::Payout>]
      required :payouts,
               -> { GrowsurfRuby::Internal::Type::ArrayOf[GrowsurfRuby::ParticipantPayoutList::Payout] }

      # @!method initialize(limit:, next_id:, payouts:)
      #   @param limit [Integer]
      #   @param next_id [String, nil]
      #   @param payouts [Array<GrowsurfRuby::Models::ParticipantPayoutList::Payout>]

      class Payout < GrowsurfRuby::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute amount
        #
        #   @return [Integer]
        required :amount, Integer

        # @!attribute commission_ids
        #
        #   @return [Array<String>]
        required :commission_ids, GrowsurfRuby::Internal::Type::ArrayOf[String], api_name: :commissionIds

        # @!attribute created_at
        #
        #   @return [Integer, nil]
        required :created_at, Integer, api_name: :createdAt, nil?: true

        # @!attribute currency_iso
        #
        #   @return [String, nil]
        required :currency_iso, String, api_name: :currencyISO, nil?: true

        # @!attribute participant_id
        #
        #   @return [String]
        required :participant_id, String, api_name: :participantId

        # @!attribute status
        #
        #   @return [Symbol, GrowsurfRuby::Models::ParticipantPayoutList::Payout::Status]
        required :status, enum: -> { GrowsurfRuby::ParticipantPayoutList::Payout::Status }

        # @!attribute amount_in_campaign_currency
        #
        #   @return [Integer, nil]
        optional :amount_in_campaign_currency, Integer, api_name: :amountInCampaignCurrency, nil?: true

        # @!attribute campaign_currency_iso
        #
        #   @return [String, nil]
        optional :campaign_currency_iso, String, api_name: :campaignCurrencyISO, nil?: true

        # @!attribute exchange_rate
        #
        #   @return [Float, nil]
        optional :exchange_rate, Float, api_name: :exchangeRate, nil?: true

        # @!attribute exchange_rate_at
        #
        #   @return [Integer, nil]
        optional :exchange_rate_at, Integer, api_name: :exchangeRateAt, nil?: true

        # @!attribute failed_at
        #
        #   @return [Integer, nil]
        optional :failed_at, Integer, api_name: :failedAt, nil?: true

        # @!attribute fx_error
        #
        #   @return [String, nil]
        optional :fx_error, String, api_name: :fxError, nil?: true

        # @!attribute issued_at
        #
        #   @return [Integer, nil]
        optional :issued_at, Integer, api_name: :issuedAt, nil?: true

        # @!attribute provider
        #
        #   @return [String, nil]
        optional :provider, String, nil?: true

        # @!attribute queued_at
        #
        #   @return [Integer, nil]
        optional :queued_at, Integer, api_name: :queuedAt, nil?: true

        # @!attribute reversed_at
        #
        #   @return [Integer, nil]
        optional :reversed_at, Integer, api_name: :reversedAt, nil?: true

        # @!method initialize(id:, amount:, commission_ids:, created_at:, currency_iso:, participant_id:, status:, amount_in_campaign_currency: nil, campaign_currency_iso: nil, exchange_rate: nil, exchange_rate_at: nil, failed_at: nil, fx_error: nil, issued_at: nil, provider: nil, queued_at: nil, reversed_at: nil)
        #   @param id [String]
        #   @param amount [Integer]
        #   @param commission_ids [Array<String>]
        #   @param created_at [Integer, nil]
        #   @param currency_iso [String, nil]
        #   @param participant_id [String]
        #   @param status [Symbol, GrowsurfRuby::Models::ParticipantPayoutList::Payout::Status]
        #   @param amount_in_campaign_currency [Integer, nil]
        #   @param campaign_currency_iso [String, nil]
        #   @param exchange_rate [Float, nil]
        #   @param exchange_rate_at [Integer]
        #   @param failed_at [Integer]
        #   @param fx_error [String, nil]
        #   @param issued_at [Integer]
        #   @param provider [String, nil]
        #   @param queued_at [Integer]
        #   @param reversed_at [Integer]

        # @see GrowsurfRuby::Models::ParticipantPayoutList::Payout#status
        module Status
          extend GrowsurfRuby::Internal::Type::Enum

          UPCOMING = :UPCOMING
          QUEUED = :QUEUED
          ISSUED = :ISSUED
          FAILED = :FAILED
          REVERSED = :REVERSED

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
