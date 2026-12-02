# frozen_string_literal: true

module GrowsurfRuby
  module Models
    module Campaign
      class Create < GrowsurfRuby::Internal::Type::BaseModel
        # @!attribute email
        #
        #   @return [String]
        required :email, String

        # @!attribute fingerprint
        #
        #   @return [String, nil]
        optional :fingerprint, String

        # @!attribute first_name
        #
        #   @return [String, nil]
        optional :first_name, String, api_name: :firstName

        # @!attribute group_id
        #   Places the new participant in this group (`grp_…`), or in Default with `null`.
        #   This is a manual placement, so the groups' email and domain rules do not apply
        #   to them. Applied only when this request creates the participant; to move an
        #   existing participant, use Update participant. An ID that is not a group in this
        #   program returns `400` and adds no one.
        #
        #   @return [String, nil]
        optional :group_id, String, api_name: :groupId, nil?: true

        # @!attribute ip_address
        #
        #   @return [String, nil]
        optional :ip_address, String, api_name: :ipAddress

        # @!attribute us_state
        #   The US state the person is in, as a two-letter code such as `FL`. Omit it or
        #   send `null` when unknown. A signup is refused with `STATE_RESTRICTED` when this
        #   state, or the state of the signup's location, is listed in
        #   `compliance.blockedUsStates`. Any other value is rejected with `400`.
        #
        #   @return [String, nil]
        optional :us_state, String, api_name: :usState, nil?: true

        # @!attribute is_affiliate
        #   Affiliate programs only. Controls affiliate enrollment for a new participant.
        #   `true` enrolls the participant with `affiliateStatus: APPROVED`; `false` creates
        #   a non-affiliate without `affiliateStatus`. Existing participants are returned
        #   unchanged.
        #
        #   @return [Boolean, nil]
        optional :is_affiliate, GrowsurfRuby::Internal::Type::Boolean, api_name: :isAffiliate

        # @!attribute language
        #   The language of the participant's portal and program emails. Stored when it is
        #   one of the program's languages. A regional tag maps to its language (for
        #   example, `fr-BE` is stored as `fr`). Any other value is ignored and the
        #   program's base language applies. Applied only when this request creates the
        #   participant.
        #
        #   @return [Symbol, GrowsurfRuby::Models::Campaign::Language, nil]
        optional :language, enum: -> { GrowsurfRuby::Campaign::Language }

        # @!attribute last_name
        #
        #   @return [String, nil]
        optional :last_name, String, api_name: :lastName

        # @!attribute metadata
        #   Shallow custom metadata object.
        #
        #   @return [Hash{Symbol=>Object}, nil]
        optional :metadata, GrowsurfRuby::Internal::Type::HashOf[GrowsurfRuby::Internal::Type::Unknown]

        # @!attribute mobile_instance_id
        #   Optional app-install scoped identifier for native mobile anti-fraud. Recommended
        #   for mobile participant creation and mobile participant token flows. The official
        #   mobile SDKs generate this as a lowercase UUID.
        #
        #   @return [String, nil]
        optional :mobile_instance_id, String, api_name: :mobileInstanceId

        # @!attribute referral_status
        #   The referral credit status; only meaningful when `referred_by` resolves to a
        #   referrer. When omitted it is derived from the program's referral trigger
        #   (`CREDIT_AWARDED`, `CREDIT_PENDING`, or `CREDIT_EXPIRED`); left unset when no
        #   referrer resolves.
        #
        #   @return [Symbol, GrowsurfRuby::Models::Campaign::Create::ReferralStatus, nil]
        optional :referral_status,
                 enum: -> { GrowsurfRuby::Campaign::Create::ReferralStatus },
                 api_name: :referralStatus

        # @!attribute referred_at
        #   When the participant was referred, in Unix milliseconds. Used only with a valid
        #   `referredBy`. If you omit `referralStatus`, GrowSurf compares this time with
        #   the program's referral credit window to set it. Defaults to the time of the
        #   request.
        #
        #   @return [Integer, nil]
        optional :referred_at, Integer, api_name: :referredAt, nil?: true

        # @!attribute referred_by
        #   Referrer participant ID or email address.
        #
        #   @return [String, nil]
        optional :referred_by, String, api_name: :referredBy

        # @!method initialize(email:, fingerprint: nil, first_name: nil, group_id: nil, ip_address: nil, us_state: nil, is_affiliate: nil, language: nil, last_name: nil, metadata: nil, mobile_instance_id: nil, referral_status: nil, referred_at: nil, referred_by: nil)
        #   Some parameter documentations has been truncated, see
        #   {GrowsurfRuby::Models::Campaign::Create} for more details.
        #
        #   @param email [String]
        #
        #   @param fingerprint [String]
        #
        #   @param first_name [String]
        #
        #   @param group_id [String, nil]
        #
        #   @param ip_address [String]
        #
        #   @param us_state [String, nil] The US state the person is in, as a two-letter code such as `FL`. Omit it or send `null` when unknown. A signup is refused with `STATE_RESTRICTED` when this state, or the state of the signup's location, is listed in `compliance.blockedUsStates`. Any other value is rejected with `400`.
        #
        #   @param is_affiliate [Boolean] Affiliate programs only. Controls affiliate enrollment for a new participant.
        #
        #   @param language [Symbol, GrowsurfRuby::Models::Campaign::Language] The language of the participant's portal and program emails. Stored when it is
        #
        #   @param last_name [String]
        #
        #   @param metadata [Hash{Symbol=>Object}] Shallow custom metadata object.
        #
        #   @param mobile_instance_id [String] Optional app-install scoped identifier for native mobile anti-fraud. Recommended
        #
        #   @param referral_status [Symbol, GrowsurfRuby::Models::Campaign::Create::ReferralStatus] The referral credit status; only meaningful when `referred_by` resolves to a ref
        #
        #   @param referred_at [Integer, nil] When the participant was referred, in Unix milliseconds. Used only with a valid
        #
        #   @param referred_by [String] Referrer participant ID or email address.

        # @see GrowsurfRuby::Models::Campaign::Create#referral_status
        module ReferralStatus
          extend GrowsurfRuby::Internal::Type::Enum

          CREDIT_PENDING = :CREDIT_PENDING
          CREDIT_AWARDED = :CREDIT_AWARDED

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
