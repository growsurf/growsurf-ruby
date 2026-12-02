# typed: strong

module GrowsurfRuby
  module Models
    module Campaign
      class Create < GrowsurfRuby::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              GrowsurfRuby::Campaign::Create,
              GrowsurfRuby::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :email

        sig { returns(T.nilable(String)) }
        attr_reader :fingerprint

        sig { params(fingerprint: String).void }
        attr_writer :fingerprint

        sig { returns(T.nilable(String)) }
        attr_reader :first_name

        sig { params(first_name: String).void }
        attr_writer :first_name

        # Places the new participant in this group (`grp_…`), or in Default with `null`.
        # This is a manual placement, so the groups' email and domain rules do not apply
        # to them. Applied only when this request creates the participant; to move an
        # existing participant, use Update participant. An ID that is not a group in this
        # program returns `400` and adds no one.
        sig { returns(T.nilable(String)) }
        attr_accessor :group_id

        sig { returns(T.nilable(String)) }
        attr_reader :ip_address

        sig { params(ip_address: String).void }
        attr_writer :ip_address

        # The US state the person is in, as a two-letter code such as `FL`. Omit it or
        # send `null` when unknown. A signup is refused with `STATE_RESTRICTED` when this
        # state, or the state of the signup's location, is listed in
        # `compliance.blockedUsStates`. Any other value is rejected with `400`.
        sig { returns(T.nilable(String)) }
        attr_accessor :us_state

        # Affiliate programs only. Controls affiliate enrollment for a new participant.
        # `true` enrolls the participant with `affiliateStatus: APPROVED`; `false` creates
        # a non-affiliate without `affiliateStatus`. Existing participants are returned
        # unchanged.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :is_affiliate

        sig { params(is_affiliate: T::Boolean).void }
        attr_writer :is_affiliate

        # The language of the participant's portal and program emails. Stored when it is
        # one of the program's languages. A regional tag maps to its language (for
        # example, `fr-BE` is stored as `fr`). Any other value is ignored and the
        # program's base language applies. Applied only when this request creates the
        # participant.
        sig { returns(T.nilable(GrowsurfRuby::Campaign::Language::OrSymbol)) }
        attr_reader :language

        sig do
          params(language: GrowsurfRuby::Campaign::Language::OrSymbol).void
        end
        attr_writer :language

        sig { returns(T.nilable(String)) }
        attr_reader :last_name

        sig { params(last_name: String).void }
        attr_writer :last_name

        # Shallow custom metadata object.
        sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
        attr_reader :metadata

        sig { params(metadata: T::Hash[Symbol, T.anything]).void }
        attr_writer :metadata

        # Optional app-install scoped identifier for native mobile anti-fraud. Recommended
        # for mobile participant creation and mobile participant token flows. The official
        # mobile SDKs generate this as a lowercase UUID.
        sig { returns(T.nilable(String)) }
        attr_reader :mobile_instance_id

        sig { params(mobile_instance_id: String).void }
        attr_writer :mobile_instance_id

        # The referral credit status; only meaningful when `referred_by` resolves to a
        # referrer. When omitted it is derived from the program's referral trigger
        # (`CREDIT_AWARDED`, `CREDIT_PENDING`, or `CREDIT_EXPIRED`); left unset when no
        # referrer resolves.
        sig do
          returns(
            T.nilable(GrowsurfRuby::Campaign::Create::ReferralStatus::OrSymbol)
          )
        end
        attr_reader :referral_status

        sig do
          params(
            referral_status:
              GrowsurfRuby::Campaign::Create::ReferralStatus::OrSymbol
          ).void
        end
        attr_writer :referral_status

        # When the participant was referred, in Unix milliseconds. Used only with a valid
        # `referredBy`. If you omit `referralStatus`, GrowSurf compares this time with
        # the program's referral credit window to set it. Defaults to the time of the
        # request.
        sig { returns(T.nilable(Integer)) }
        attr_accessor :referred_at

        # Referrer participant ID or email address.
        sig { returns(T.nilable(String)) }
        attr_reader :referred_by

        sig { params(referred_by: String).void }
        attr_writer :referred_by

        sig do
          params(
            email: String,
            fingerprint: String,
            first_name: String,
            group_id: T.nilable(String),
            ip_address: String,
            us_state: T.nilable(String),
            is_affiliate: T::Boolean,
            language: GrowsurfRuby::Campaign::Language::OrSymbol,
            last_name: String,
            metadata: T::Hash[Symbol, T.anything],
            mobile_instance_id: String,
            referral_status:
              GrowsurfRuby::Campaign::Create::ReferralStatus::OrSymbol,
            referred_at: T.nilable(Integer),
            referred_by: String
          ).returns(T.attached_class)
        end
        def self.new(
          email:,
          fingerprint: nil,
          first_name: nil,
          group_id: nil,
          ip_address: nil,
          # The US state the person is in, as a two-letter code such as `FL`. Omit it or
          # send `null` when unknown. A signup is refused with `STATE_RESTRICTED` when this
          # state, or the state of the signup's location, is listed in
          # `compliance.blockedUsStates`. Any other value is rejected with `400`.
          us_state: nil,
          # Affiliate programs only. Controls affiliate enrollment for a new participant.
          # `true` enrolls the participant with `affiliateStatus: APPROVED`; `false` creates
          # a non-affiliate without `affiliateStatus`. Existing participants are returned
          # unchanged.
          is_affiliate: nil,
          # The language of the participant's portal and program emails. Stored when it is
          # one of the program's languages. A regional tag maps to its language (for
          # example, `fr-BE` is stored as `fr`). Any other value is ignored and the
          # program's base language applies. Applied only when this request creates the
          # participant.
          language: nil,
          last_name: nil,
          # Shallow custom metadata object.
          metadata: nil,
          # Optional app-install scoped identifier for native mobile anti-fraud. Recommended
          # for mobile participant creation and mobile participant token flows. The official
          # mobile SDKs generate this as a lowercase UUID.
          mobile_instance_id: nil,
          # The referral credit status; only meaningful when `referred_by` resolves to a
          # referrer. When omitted it is derived from the program's referral trigger
          # (`CREDIT_AWARDED`, `CREDIT_PENDING`, or `CREDIT_EXPIRED`); left unset when no
          # referrer resolves.
          referral_status: nil,
          # When the participant was referred, in Unix milliseconds. Used only with a valid
          # `referredBy`. If you omit `referralStatus`, GrowSurf compares this time with
          # the program's referral credit window to set it. Defaults to the time of the
          # request.
          referred_at: nil,
          # Referrer participant ID or email address.
          referred_by: nil
        )
        end

        sig do
          override.returns(
            {
              email: String,
              fingerprint: String,
              first_name: String,
              group_id: T.nilable(String),
              ip_address: String,
              us_state: T.nilable(String),
              is_affiliate: T::Boolean,
              language: GrowsurfRuby::Campaign::Language::OrSymbol,
              last_name: String,
              metadata: T::Hash[Symbol, T.anything],
              mobile_instance_id: String,
              referral_status:
                GrowsurfRuby::Campaign::Create::ReferralStatus::OrSymbol,
              referred_at: T.nilable(Integer),
              referred_by: String
            }
          )
        end
        def to_hash
        end

        module ReferralStatus
          extend GrowsurfRuby::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, GrowsurfRuby::Campaign::Create::ReferralStatus)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CREDIT_PENDING =
            T.let(
              :CREDIT_PENDING,
              GrowsurfRuby::Campaign::Create::ReferralStatus::TaggedSymbol
            )
          CREDIT_AWARDED =
            T.let(
              :CREDIT_AWARDED,
              GrowsurfRuby::Campaign::Create::ReferralStatus::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                GrowsurfRuby::Campaign::Create::ReferralStatus::TaggedSymbol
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
