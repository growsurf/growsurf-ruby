# frozen_string_literal: true

module GrowsurfRuby
  module Models
    # @see GrowsurfRuby::Resources::Campaign#retrieve
    class CampaignAPI < GrowsurfRuby::Internal::Type::BaseModel
      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute impression_count
      #
      #   @return [Integer]
      required :impression_count, Integer, api_name: :impressionCount

      # @!attribute invite_count
      #
      #   @return [Integer]
      required :invite_count, Integer, api_name: :inviteCount

      # @!attribute name
      #
      #   @return [String]
      required :name, String

      # @!attribute participant_count
      #
      #   @return [Integer]
      required :participant_count, Integer, api_name: :participantCount

      # @!attribute referral_count
      #
      #   @return [Integer]
      required :referral_count, Integer, api_name: :referralCount

      # @!attribute rewards
      #
      #   @return [Array<GrowsurfRuby::Models::CampaignAPI::Reward>]
      required :rewards, -> { GrowsurfRuby::Internal::Type::ArrayOf[GrowsurfRuby::CampaignAPI::Reward] }

      # @!attribute status
      #
      #   @return [Symbol, GrowsurfRuby::Models::CampaignAPI::Status]
      required :status, enum: -> { GrowsurfRuby::CampaignAPI::Status }

      # @!attribute type
      #
      #   @return [Symbol, GrowsurfRuby::Models::CampaignAPI::Type]
      required :type, enum: -> { GrowsurfRuby::CampaignAPI::Type }

      # @!attribute winner_count
      #
      #   @return [Integer]
      required :winner_count, Integer, api_name: :winnerCount

      # @!attribute currency_iso
      #
      #   @return [String, nil]
      optional :currency_iso, String, api_name: :currencyISO, nil?: true

      # @!method initialize(id:, impression_count:, invite_count:, name:, participant_count:, referral_count:, rewards:, status:, type:, winner_count:, currency_iso: nil)
      #   @param id [String]
      #   @param impression_count [Integer]
      #   @param invite_count [Integer]
      #   @param name [String]
      #   @param participant_count [Integer]
      #   @param referral_count [Integer]
      #   @param rewards [Array<GrowsurfRuby::Models::CampaignAPI::Reward>]
      #   @param status [Symbol, GrowsurfRuby::Models::CampaignAPI::Status]
      #   @param type [Symbol, GrowsurfRuby::Models::CampaignAPI::Type]
      #   @param winner_count [Integer]
      #   @param currency_iso [String]

      class Reward < GrowsurfRuby::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute is_unlimited
        #
        #   @return [Boolean]
        required :is_unlimited, GrowsurfRuby::Internal::Type::Boolean, api_name: :isUnlimited

        # @!attribute metadata
        #   Shallow custom metadata object.
        #
        #   @return [Hash{Symbol=>Object}]
        required :metadata, GrowsurfRuby::Internal::Type::HashOf[GrowsurfRuby::Internal::Type::Unknown]

        # @!attribute type
        #
        #   @return [Symbol, GrowsurfRuby::Models::CampaignAPI::Reward::Type]
        required :type, enum: -> { GrowsurfRuby::CampaignAPI::Reward::Type }

        # @!attribute commission_structure
        #
        #   @return [GrowsurfRuby::Models::CommissionStructure, nil]
        optional :commission_structure,
                 -> { GrowsurfRuby::CommissionStructure },
                 api_name: :commissionStructure,
                 nil?: true

        # @!attribute conversions_required
        #
        #   @return [Integer, nil]
        optional :conversions_required, Integer, api_name: :conversionsRequired, nil?: true

        # @!attribute coupon_code
        #   Legacy static coupon code shown to the referrer in the reward-won email and
        #   webhook. Display text only; superseded by a connected billing integration's
        #   issued coupon when one exists.
        #
        #   @return [String, nil]
        optional :coupon_code, String, api_name: :couponCode, nil?: true

        # @!attribute description
        #
        #   @return [String, nil]
        optional :description, String, nil?: true

        # @!attribute event
        #   The referral event that earns this Campaign Reward. Present only for
        #   `SINGLE_SIDED`, `DOUBLE_SIDED`, and `MILESTONE` rewards. Legacy Campaign
        #   Rewards return `CONVERSION`.
        #
        #   @return [Symbol, GrowsurfRuby::Models::CampaignAPI::Reward::Event, nil]
        optional :event, enum: -> { GrowsurfRuby::CampaignAPI::Reward::Event }, nil?: true

        # @!attribute group_id
        #   The group this reward belongs to (`grp_…`), or `null` for Default. A participant
        #   earns only their own group's rewards.
        #
        #   @return [String, nil]
        optional :group_id, String, api_name: :groupId, nil?: true

        # @!attribute image_url
        #
        #   @return [String, nil]
        optional :image_url, String, api_name: :imageUrl, nil?: true

        # @!attribute image_icon_key
        #   The starter icon shown for the reward, or `null` when `imageUrl` is your own
        #   image.
        #
        #   @return [Symbol, GrowsurfRuby::Models::CampaignAPI::Reward::ImageIconKey, nil]
        optional :image_icon_key,
                 enum: -> { GrowsurfRuby::CampaignAPI::Reward::ImageIconKey },
                 api_name: :imageIconKey,
                 nil?: true

        # @!attribute limit
        #   `-1` represents an unlimited reward in REST responses.
        #
        #   @return [Integer, nil]
        optional :limit, Integer, nil?: true

        # @!attribute limit_duration
        #
        #   @return [Symbol, GrowsurfRuby::Models::CampaignAPI::Reward::LimitDuration, nil]
        optional :limit_duration,
                 enum: -> { GrowsurfRuby::CampaignAPI::Reward::LimitDuration },
                 api_name: :limitDuration,
                 nil?: true

        # @!attribute next_milestone_prefix
        #   Text shown before a participant's referral count in milestone-progress copy.
        #   Applies to `MILESTONE` rewards.
        #
        #   @return [String, nil]
        optional :next_milestone_prefix, String, api_name: :nextMilestonePrefix, nil?: true

        # @!attribute next_milestone_suffix
        #   Text shown after a participant's referral count in milestone-progress copy.
        #   Applies to `MILESTONE` rewards.
        #
        #   @return [String, nil]
        optional :next_milestone_suffix, String, api_name: :nextMilestoneSuffix, nil?: true

        # @!attribute number_of_winners
        #   The number of winners (`LEADERBOARD` rewards only). With `limitDuration`
        #   `PER_MONTH` this many win each month, otherwise this many win in total.
        #
        #   @return [Integer, nil]
        optional :number_of_winners, Integer, api_name: :numberOfWinners, nil?: true

        # @!attribute order
        #
        #   @return [Integer, nil]
        optional :order, Integer, nil?: true

        # @!attribute referral_coupon_code
        #   Legacy static coupon code shown to the referred friend (double-sided rewards)
        #   in the reward-won email and webhook. Display text only; superseded by a
        #   connected billing integration's issued coupon when one exists.
        #
        #   @return [String, nil]
        optional :referral_coupon_code, String, api_name: :referralCouponCode, nil?: true

        # @!attribute referral_description
        #
        #   @return [String, nil]
        optional :referral_description, String, api_name: :referralDescription, nil?: true

        # @!attribute referred_reward_upfront
        #
        #   @return [Boolean, nil]
        optional :referred_reward_upfront,
                 GrowsurfRuby::Internal::Type::Boolean,
                 api_name: :referredRewardUpfront

        # @!attribute referred_value
        #   Tax treatment override for the referred friend's side of a double-sided reward.
        #
        #   @return [GrowsurfRuby::Models::RewardTaxValuation, nil]
        optional :referred_value,
                 -> { GrowsurfRuby::RewardTaxValuation },
                 api_name: :referredValue,
                 nil?: true

        # @!attribute value
        #   Tax valuation for the reward (the referrer's side of a double-sided reward).
        #
        #   @return [GrowsurfRuby::Models::RewardTaxValuation, nil]
        optional :value, -> { GrowsurfRuby::RewardTaxValuation }, nil?: true

        # @!method initialize(id:, is_unlimited:, metadata:, type:, commission_structure: nil, conversions_required: nil, coupon_code: nil, description: nil, event: nil, group_id: nil, image_url: nil, image_icon_key: nil, limit: nil, limit_duration: nil, next_milestone_prefix: nil, next_milestone_suffix: nil, number_of_winners: nil, order: nil, referral_coupon_code: nil, referral_description: nil, referred_reward_upfront: nil, referred_value: nil, value: nil)
        #   @param id [String]
        #
        #   @param is_unlimited [Boolean]
        #
        #   @param metadata [Hash{Symbol=>Object}] Shallow custom metadata object.
        #
        #   @param type [Symbol, GrowsurfRuby::Models::CampaignAPI::Reward::Type]
        #
        #   @param commission_structure [GrowsurfRuby::Models::CommissionStructure, nil]
        #
        #   @param conversions_required [Integer, nil]
        #
        #   @param coupon_code [String, nil] Legacy static coupon code shown to the referrer in the reward-won email and web
        #
        #   @param description [String, nil]
        #
        #   @param event [Symbol, GrowsurfRuby::Models::CampaignAPI::Reward::Event, nil] The referral event that earns this Campaign Reward.
        #
        #   @param group_id [String, nil]
        #
        #   @param image_url [String, nil]
        #
        #   @param image_icon_key [Symbol, GrowsurfRuby::Models::CampaignAPI::Reward::ImageIconKey, nil] The starter icon shown for the reward, or `null` when `imageUrl` is your own image.
        #
        #   @param limit [Integer, nil] `-1` represents an unlimited reward in REST responses.
        #
        #   @param limit_duration [Symbol, GrowsurfRuby::Models::CampaignAPI::Reward::LimitDuration, nil]
        #
        #   @param next_milestone_prefix [String, nil] Text shown before a participant's referral count in milestone-progress copy. App
        #
        #   @param next_milestone_suffix [String, nil] Text shown after a participant's referral count in milestone-progress copy. Appl
        #
        #   @param number_of_winners [Integer, nil] The number of winners (`LEADERBOARD` rewards only). With `limitDuration` `PER_MO
        #
        #   @param order [Integer, nil]
        #
        #   @param referral_coupon_code [String, nil] Legacy static coupon code shown to the referred friend (double-sided rewards) in
        #
        #   @param referral_description [String, nil]
        #
        #   @param referred_reward_upfront [Boolean]
        #
        #   @param referred_value [GrowsurfRuby::Models::RewardTaxValuation, nil] Tax treatment override for the referred friend's side of a double-sided reward.
        #
        #   @param value [GrowsurfRuby::Models::RewardTaxValuation, nil] Tax valuation for the reward (the referrer's side of a double-sided reward).

        # @see GrowsurfRuby::Models::CampaignAPI::Reward#type
        module Type
          extend GrowsurfRuby::Internal::Type::Enum

          SINGLE_SIDED = :SINGLE_SIDED
          DOUBLE_SIDED = :DOUBLE_SIDED
          MILESTONE = :MILESTONE
          LEADERBOARD = :LEADERBOARD
          AFFILIATE = :AFFILIATE

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see GrowsurfRuby::Models::CampaignAPI::Reward#event
        module Event
          extend GrowsurfRuby::Internal::Type::Enum

          LEAD = :LEAD
          CONVERSION = :CONVERSION

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see GrowsurfRuby::Models::CampaignAPI::Reward#limit_duration
        module LimitDuration
          extend GrowsurfRuby::Internal::Type::Enum

          IN_TOTAL = :IN_TOTAL
          PER_MONTH = :PER_MONTH
          PER_YEAR = :PER_YEAR

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see GrowsurfRuby::Models::CampaignAPI::Reward#image_icon_key
        module ImageIconKey
          extend GrowsurfRuby::Internal::Type::Enum

          GIFT_1 = :GIFT_1
          GIFT_2 = :GIFT_2
          GIFT_3 = :GIFT_3
          GIFT_4 = :GIFT_4
          GIFT_5 = :GIFT_5
          GIFT_6 = :GIFT_6
          GIFT_CARD = :GIFT_CARD
          CASH = :CASH
          COIN = :COIN
          CARD = :CARD
          STAR_1 = :STAR_1
          STAR_2 = :STAR_2
          STAR_3 = :STAR_3
          TROPHY = :TROPHY
          CROWN = :CROWN
          SEAL = :SEAL
          HEART_1 = :HEART_1
          HEART_2 = :HEART_2
          TAG = :TAG
          DIAMOND = :DIAMOND
          CONFETTI = :CONFETTI
          ROCKET = :ROCKET

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see GrowsurfRuby::Models::CampaignAPI#status
      module Status
        extend GrowsurfRuby::Internal::Type::Enum

        DRAFT = :DRAFT
        PENDING = :PENDING
        IN_PROGRESS = :IN_PROGRESS
        COMPLETE = :COMPLETE
        CANCELLED = :CANCELLED
        DELETED = :DELETED

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see GrowsurfRuby::Models::CampaignAPI#type
      module Type
        extend GrowsurfRuby::Internal::Type::Enum

        REFERRAL = :REFERRAL
        AFFILIATE = :AFFILIATE

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
