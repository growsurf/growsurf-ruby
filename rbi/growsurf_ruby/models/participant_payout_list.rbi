# typed: strong

module GrowsurfRuby
  module Models
    class ParticipantPayoutList < GrowsurfRuby::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            GrowsurfRuby::ParticipantPayoutList,
            GrowsurfRuby::Internal::AnyHash
          )
        end

      sig { returns(Integer) }
      attr_accessor :limit

      sig { returns(T.nilable(String)) }
      attr_accessor :next_id

      sig { returns(T::Array[GrowsurfRuby::ParticipantPayoutList::Payout]) }
      attr_accessor :payouts

      sig do
        params(
          limit: Integer,
          next_id: T.nilable(String),
          payouts: T::Array[GrowsurfRuby::ParticipantPayoutList::Payout::OrHash]
        ).returns(T.attached_class)
      end
      def self.new(limit:, next_id:, payouts:)
      end

      sig do
        override.returns(
          {
            limit: Integer,
            next_id: T.nilable(String),
            payouts: T::Array[GrowsurfRuby::ParticipantPayoutList::Payout]
          }
        )
      end
      def to_hash
      end

      class Payout < GrowsurfRuby::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              GrowsurfRuby::ParticipantPayoutList::Payout,
              GrowsurfRuby::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :id

        sig { returns(Integer) }
        attr_accessor :amount

        sig { returns(T::Array[String]) }
        attr_accessor :commission_ids

        sig { returns(T.nilable(Integer)) }
        attr_accessor :created_at

        sig { returns(T.nilable(String)) }
        attr_accessor :currency_iso

        sig { returns(String) }
        attr_accessor :participant_id

        sig do
          returns(
            GrowsurfRuby::ParticipantPayoutList::Payout::Status::TaggedSymbol
          )
        end
        attr_accessor :status

        sig { returns(T.nilable(Integer)) }
        attr_accessor :amount_in_campaign_currency

        sig { returns(T.nilable(String)) }
        attr_accessor :campaign_currency_iso

        sig { returns(T.nilable(Float)) }
        attr_accessor :exchange_rate

        sig { returns(T.nilable(Integer)) }
        attr_reader :exchange_rate_at

        sig { params(exchange_rate_at: T.nilable(Integer)).void }
        attr_writer :exchange_rate_at

        sig { returns(T.nilable(Integer)) }
        attr_reader :failed_at

        sig { params(failed_at: T.nilable(Integer)).void }
        attr_writer :failed_at

        sig { returns(T.nilable(String)) }
        attr_accessor :fx_error

        sig { returns(T.nilable(Integer)) }
        attr_reader :issued_at

        sig { params(issued_at: T.nilable(Integer)).void }
        attr_writer :issued_at

        sig { returns(T.nilable(String)) }
        attr_accessor :provider

        sig { returns(T.nilable(Integer)) }
        attr_reader :queued_at

        sig { params(queued_at: T.nilable(Integer)).void }
        attr_writer :queued_at

        sig { returns(T.nilable(Integer)) }
        attr_reader :reversed_at

        sig { params(reversed_at: T.nilable(Integer)).void }
        attr_writer :reversed_at

        sig do
          params(
            id: String,
            amount: Integer,
            commission_ids: T::Array[String],
            created_at: T.nilable(Integer),
            currency_iso: T.nilable(String),
            participant_id: String,
            status:
              GrowsurfRuby::ParticipantPayoutList::Payout::Status::OrSymbol,
            amount_in_campaign_currency: T.nilable(Integer),
            campaign_currency_iso: T.nilable(String),
            exchange_rate: T.nilable(Float),
            exchange_rate_at: T.nilable(Integer),
            failed_at: T.nilable(Integer),
            fx_error: T.nilable(String),
            issued_at: T.nilable(Integer),
            provider: T.nilable(String),
            queued_at: T.nilable(Integer),
            reversed_at: T.nilable(Integer)
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          amount:,
          commission_ids:,
          created_at:,
          currency_iso:,
          participant_id:,
          status:,
          amount_in_campaign_currency: nil,
          campaign_currency_iso: nil,
          exchange_rate: nil,
          exchange_rate_at: nil,
          failed_at: nil,
          fx_error: nil,
          issued_at: nil,
          provider: nil,
          queued_at: nil,
          reversed_at: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              amount: Integer,
              commission_ids: T::Array[String],
              created_at: T.nilable(Integer),
              currency_iso: T.nilable(String),
              participant_id: String,
              status:
                GrowsurfRuby::ParticipantPayoutList::Payout::Status::TaggedSymbol,
              amount_in_campaign_currency: T.nilable(Integer),
              campaign_currency_iso: T.nilable(String),
              exchange_rate: T.nilable(Float),
              exchange_rate_at: T.nilable(Integer),
              failed_at: T.nilable(Integer),
              fx_error: T.nilable(String),
              issued_at: T.nilable(Integer),
              provider: T.nilable(String),
              queued_at: T.nilable(Integer),
              reversed_at: T.nilable(Integer)
            }
          )
        end
        def to_hash
        end

        module Status
          extend GrowsurfRuby::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, GrowsurfRuby::ParticipantPayoutList::Payout::Status)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          UPCOMING =
            T.let(
              :UPCOMING,
              GrowsurfRuby::ParticipantPayoutList::Payout::Status::TaggedSymbol
            )
          QUEUED =
            T.let(
              :QUEUED,
              GrowsurfRuby::ParticipantPayoutList::Payout::Status::TaggedSymbol
            )
          ISSUED =
            T.let(
              :ISSUED,
              GrowsurfRuby::ParticipantPayoutList::Payout::Status::TaggedSymbol
            )
          FAILED =
            T.let(
              :FAILED,
              GrowsurfRuby::ParticipantPayoutList::Payout::Status::TaggedSymbol
            )
          REVERSED =
            T.let(
              :REVERSED,
              GrowsurfRuby::ParticipantPayoutList::Payout::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                GrowsurfRuby::ParticipantPayoutList::Payout::Status::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
