# typed: strong

module GrowsurfRuby
  module Resources
    class Campaign
      sig { returns(GrowsurfRuby::Resources::Campaign::Participant) }
      attr_reader :participant

      # Participant reward retrieval and manual reward operations.
      sig { returns(GrowsurfRuby::Resources::Campaign::Reward) }
      attr_reader :reward

      # Affiliate transaction, commission, and payout operations.
      sig { returns(GrowsurfRuby::Resources::Campaign::Commission) }
      attr_reader :commission

      # Campaign reward configuration operations.
      sig { returns(GrowsurfRuby::Resources::Campaign::Rewards) }
      attr_reader :rewards

      # Program Resource management and secure FILE upload operations.
      sig { returns(GrowsurfRuby::Resources::Campaign::ProgramResources) }
      attr_reader :resources

      # Group operations. Groups give some participants a different reward list.
      sig { returns(GrowsurfRuby::Resources::Campaign::Groups) }
      attr_reader :groups

      # Program Editor "Design" tab configuration operations.
      sig { returns(GrowsurfRuby::Resources::Campaign::Design) }
      attr_reader :design

      # Custom domain operations for a program's landing pages.
      sig { returns(GrowsurfRuby::Resources::Campaign::CustomDomain) }
      attr_reader :custom_domain

      # Program Editor "Emails" tab configuration operations.
      sig { returns(GrowsurfRuby::Resources::Campaign::Emails) }
      attr_reader :emails

      # Program Editor "Options" tab configuration operations.
      sig { returns(GrowsurfRuby::Resources::Campaign::Options) }
      attr_reader :options

      # Program Editor "Installation" tab configuration operations.
      sig { returns(GrowsurfRuby::Resources::Campaign::Installation) }
      attr_reader :installation

      # Integration status operations.
      sig { returns(GrowsurfRuby::Resources::Campaign::Integrations) }
      attr_reader :integrations

      # Program webhook configuration operations.
      sig { returns(GrowsurfRuby::Resources::Campaign::Webhooks) }
      attr_reader :webhooks

      # Retrieves a program for the given program ID.
      sig do
        params(
          id: String,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::CampaignAPI)
      end
      def retrieve(
        # GrowSurf program ID.
        id,
        request_options: {}
      )
      end

      # Retrieves a list of your programs. Deleted programs are not returned.
      sig do
        params(request_options: GrowsurfRuby::RequestOptions::OrHash).returns(
          GrowsurfRuby::Models::CampaignListResponse
        )
      end
      def list(request_options: {})
      end

      # Creates a new program, plus any optional campaign rewards. The new program is
      # created in `DRAFT` status and owned by the API key's bound team.
      sig do
        params(
          type: GrowsurfRuby::CampaignCreateParams::Type::OrSymbol,
          company_logo_image_url: T.nilable(String),
          company_name: T.nilable(String),
          currency_iso: String,
          goal: GrowsurfRuby::CampaignCreateParams::Goal::OrSymbol,
          name: String,
          rewards: T::Array[GrowsurfRuby::Campaign::RewardCreateParams::OrHash],
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::CampaignAPI)
      end
      def create(
        # The program type. Immutable after creation.
        type:,
        company_logo_image_url: nil,
        company_name: nil,
        # ISO 4217 currency code. Defaults to USD. Chosen when the program is created and
        # immutable afterward — it cannot be changed on update.
        currency_iso: nil,
        # What the program is for, which seeds share settings that suit that audience.
        # Programs whose participants refer other businesses start with the LinkedIn share
        # button visible; consumer, financial, education, insurance, telehealth,
        # newsletter, and waitlist programs start with it hidden. Set only when the
        # program is created.
        goal: nil,
        # The program name. Defaults to a generated friendly label plus the creation date.
        name: nil,
        # Optional inline rewards to create with the program.
        rewards: nil,
        request_options: {}
      )
      end

      # Updates a program's identity and lifecycle. Only the fields you send are
      # changed. `type`, `urlId`, and `currencyISO` are immutable. Editor-tab
      # configuration (design, emails, options, installation) is edited via the
      # dedicated config sub-resources, not here. The program cannot be deleted via this
      # endpoint.
      # Changes to participant email content are checked before saving. Rejected content
      # returns `400` and is not saved. A concurrent edit can return `409`; reload the
      # program before retrying.
      sig do
        params(
          id: String,
          company_logo_image_url: T.nilable(String),
          company_name: T.nilable(String),
          name: String,
          status: GrowsurfRuby::CampaignUpdateParams::Status::OrSymbol,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::CampaignAPI)
      end
      def update(
        # Path param: GrowSurf program ID.
        id,
        # Body param
        company_logo_image_url: nil,
        # Body param
        company_name: nil,
        # Body param
        name: nil,
        # Body param: The requested program status. `IN_PROGRESS` publishes or resumes
        # the program; `COMPLETE` ends it. Any other value returns a `400`.
        status: nil,
        request_options: {}
      )
      end

      # Clones an existing program into a new `DRAFT` program. Integrations and
      # credentials are not copied; active rewards are cloned.
      # A concurrent edit to the program can return `409`; retry the clone.
      sig do
        params(
          id: String,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::CampaignAPI)
      end
      def clone(
        # GrowSurf program ID.
        id,
        request_options: {}
      )
      end

      # Renders the program's current saved configuration into two preview images: what
      # a participant sees when they share, and what a referred friend sees. When the
      # program uses GrowSurf-hosted pages, the images show those pages. Otherwise they
      # show the GrowSurf window and the referred-friend experience on a sample page. If
      # a hosted page cannot be loaded, that image shows the sample page instead. Use
      # them to show a person what the draft looks like before anything launches. The
      # images do not show the program's installed website, so they do not prove an
      # installation. Each URL is private and expires; capture again when you need a
      # fresh view. Only the account owner's credential can capture screenshots, and the
      # endpoint takes no request body.
      sig do
        params(
          id: String,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(
          GrowsurfRuby::Models::CampaignCaptureReferralFlowScreenshotsResponse
        )
      end
      def capture_referral_flow_screenshots(
        # GrowSurf program ID.
        id,
        request_options: {}
      )
      end

      # Invites someone to join the affiliate program. GrowSurf emails them a single-use
      # accept link; accepting it enrolls them as an approved affiliate without going
      # through the public application. One active invite can exist per email address.
      sig do
        params(
          id: String,
          email: String,
          first_name: String,
          last_name: String,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::AffiliateInvite)
      end
      def create_affiliate_invite(
        # GrowSurf program ID.
        id,
        # Valid email address to invite. Maximum 255 characters.
        email:,
        # Invitee first name, used in the invite email. Maximum 255 characters.
        first_name: nil,
        # Invitee last name. Maximum 255 characters.
        last_name: nil,
        request_options: {}
      )
      end

      # Creates or returns a participant using the same input behavior as Add
      # Participant, then returns a participant-scoped token for GrowSurf mobile SDK
      # participant endpoints. Use this endpoint from your backend after your mobile app
      # authenticates a signed-in user. The program must have mobile SDK access enabled.
      sig do
        params(
          id: String,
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
          referred_by: String,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(
          GrowsurfRuby::Models::CampaignCreateMobileParticipantTokenResponse
        )
      end
      def create_mobile_participant_token(
        # GrowSurf program ID.
        id,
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
        referral_status: nil,
        # When the participant was referred, in Unix milliseconds. Used only with a valid
        # `referredBy`. If you omit `referralStatus`, GrowSurf compares this time with
        # the program's referral credit window to set it. Defaults to the time of the
        # request.
        referred_at: nil,
        # Referrer participant ID or email address.
        referred_by: nil,
        request_options: {}
      )
      end

      # Lists an affiliate program's applications, newest first. Applications exist on
      # programs that review public signups (an `affiliateApplicationMode` of
      # `MANUAL_REVIEW` or `AUTO_APPROVE`). A pending applicant is not a participant
      # until their application is approved.
      sig do
        params(
          id: String,
          limit: Integer,
          offset: Integer,
          status:
            GrowsurfRuby::CampaignListAffiliateApplicationsParams::Status::OrSymbol,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::Models::AffiliateApplicationListResponse)
      end
      def list_affiliate_applications(
        # GrowSurf program ID.
        id,
        # How many applications to return per page (1-100).
        limit: nil,
        # Offset number used to skip through a result set.
        offset: nil,
        # Only return applications with this status.
        status: nil,
        request_options: {}
      )
      end

      # Lists an affiliate program's enrollment invites, newest first.
      sig do
        params(
          id: String,
          limit: Integer,
          offset: Integer,
          status:
            GrowsurfRuby::CampaignListAffiliateInvitesParams::Status::OrSymbol,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::Models::AffiliateInviteListResponse)
      end
      def list_affiliate_invites(
        # GrowSurf program ID.
        id,
        # How many invites to return per page (1-100).
        limit: nil,
        # Offset number used to skip through a result set.
        offset: nil,
        # Only return invites with this status.
        status: nil,
        request_options: {}
      )
      end

      # **Affiliate programs only.** Retrieves a paged list of all participant
      # commissions in an affiliate program.
      sig do
        params(
          id: String,
          limit: Integer,
          next_id: String,
          status: GrowsurfRuby::CampaignListCommissionsParams::Status::OrSymbol,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::ParticipantCommissionList)
      end
      def list_commissions(
        # GrowSurf program ID.
        id,
        # Number of results to return. Maximum 100.
        limit: nil,
        # ID to start the next paged result set with.
        next_id: nil,
        # Participant commission status.
        status: nil,
        request_options: {}
      )
      end

      # Retrieves participants in leaderboard order for the specified leaderboard type.
      sig do
        params(
          id: String,
          is_monthly: T::Boolean,
          leaderboard_type:
            GrowsurfRuby::CampaignListLeaderboardParams::LeaderboardType::OrSymbol,
          limit: Integer,
          next_id: String,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::ParticipantList)
      end
      def list_leaderboard(
        # GrowSurf program ID.
        id,
        # Deprecated. Use `leaderboardType=CURRENT_MONTH` instead.
        is_monthly: nil,
        # Leaderboard ordering mode.
        leaderboard_type: nil,
        # Number of results to return. Maximum 100.
        limit: nil,
        # ID to start the next paged result set with.
        next_id: nil,
        request_options: {}
      )
      end

      # Retrieves a paged list of participants in a program.
      sig do
        params(
          id: String,
          group_id: String,
          limit: Integer,
          metadata: T::Hash[Symbol, String],
          next_id: String,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::ParticipantList)
      end
      def list_participants(
        # GrowSurf program ID.
        id,
        # Return only this group's members. Default has no ID, so it cannot be named
        # here. An ID that is not a group in this program returns `404`.
        group_id: nil,
        # Number of results to return. Maximum 100.
        limit: nil,
        # Return only participants whose metadata matches every given key and value
        # exactly. Send each pair as `metadata[key]=value`. Up to 3 keys per request.
        # Values compare as strings, which is how metadata is stored.
        metadata: nil,
        # ID to start the next paged result set with.
        next_id: nil,
        request_options: {}
      )
      end

      # **Affiliate programs only.** Retrieves a paged list of all participant payouts
      # in an affiliate program.
      sig do
        params(
          id: String,
          limit: Integer,
          next_id: String,
          status: GrowsurfRuby::CampaignListPayoutsParams::Status::OrSymbol,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::ParticipantPayoutList)
      end
      def list_payouts(
        # GrowSurf program ID.
        id,
        # Number of results to return. Maximum 100.
        limit: nil,
        # ID to start the next paged result set with.
        next_id: nil,
        # Participant payout status.
        status: nil,
        request_options: {}
      )
      end

      # Retrieves a list of all referrals and email invites made by participants in a
      # program.
      sig do
        params(
          id: String,
          desc: T::Boolean,
          email: String,
          first_name: String,
          last_name: String,
          limit: Integer,
          next_id: String,
          offset: Integer,
          referral_status: GrowsurfRuby::Campaign::ReferralStatus::OrSymbol,
          sort_by: GrowsurfRuby::CampaignListReferralsParams::SortBy::OrSymbol,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::ReferralList)
      end
      def list_referrals(
        # GrowSurf program ID.
        id,
        # Return results in descending order when true.
        desc: nil,
        # URL-encoded email value to filter referral results.
        email: nil,
        # First name value to filter results.
        first_name: nil,
        # Last name value to filter results.
        last_name: nil,
        # Number of results to return. Maximum 100.
        limit: nil,
        # ID to start the next paged result set with.
        next_id: nil,
        # Offset number used to skip through a result set.
        offset: nil,
        referral_status: nil,
        # Field used to sort referral results.
        sort_by: nil,
        request_options: {}
      )
      end

      # Re-sends a pending invite with a fresh accept link (the previous link stops working).
      # Resends are rate limited per invite; retry after a few minutes if a resend was just sent.
      sig do
        params(
          invite_id: String,
          id: String,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::AffiliateInvite)
      end
      def resend_affiliate_invite(
        # Affiliate invite ID.
        invite_id,
        # GrowSurf program ID.
        id:,
        request_options: {}
      )
      end

      # Returns one affiliate application, including its submitted form answers.
      sig do
        params(
          application_id: String,
          id: String,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::AffiliateApplication)
      end
      def retrieve_affiliate_application(
        # Affiliate application ID.
        application_id,
        # GrowSurf program ID.
        id:,
        request_options: {}
      )
      end

      # Retrieves analytics for a program. Pass `interval` to also get a time-series (`series`)
      # alongside the totals, and `include` to add previous-period totals, status breakdowns,
      # derived rates, email performance, or participant engagement. Add `engagement` for
      # covered activity totals, comparisons, series, and breakdowns. Unknown coverage returns
      # explicit unavailable states rather than zeroes.
      sig do
        params(
          id: String,
          days: Integer,
          end_date: Integer,
          include: String,
          interval:
            GrowsurfRuby::CampaignRetrieveAnalyticsParams::Interval::OrSymbol,
          platform:
            GrowsurfRuby::CampaignRetrieveAnalyticsParams::Platform::OrSymbol,
          start_date: Integer,
          timezone: String,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::Models::CampaignRetrieveAnalyticsResponse)
      end
      def retrieve_analytics(
        # GrowSurf program ID.
        id,
        # Last number of days to retrieve analytics for. Defaults to 365. Maximum 1825.
        days: nil,
        # End date of the analytics timeframe as a Unix timestamp in milliseconds.
        # Required if `days` is not set.
        end_date: nil,
        # Comma-separated list of optional data to include: `previousPeriod` adds totals for the
        # equal-length window immediately before the requested one; `statusCounts` adds reward
        # (and, for affiliate programs, affiliate/commission/payout) status breakdowns; `rates`
        # adds derived referral rates; `email` adds `sent`, `delivered`, `opened`, `clicked`,
        # `bounced`, `spamComplaints`, and per-email-type metrics. When `email` and an interval
        # are both requested, each `series` item also contains counts for emails sent during that
        # period. Combine `email` with `previousPeriod` to include the same email metrics in both
        # windows.
        include: nil,
        # When set to `day`, `week`, or `month`, the response also includes a `series` array
        # with per-period totals and uses the same bucket size for `engagement.series`.
        # Defaults to `total` (no legacy series); `engagement.series` uses daily buckets when
        # `interval` is `total` or omitted.
        interval: nil,
        # Participant platform used for `engagement`. Defaults to `ALL`.
        platform: nil,
        # Start date of the analytics timeframe as a Unix timestamp in milliseconds.
        # Required if `days` is not set.
        start_date: nil,
        # IANA timezone used for engagement periods and buckets. Defaults to `UTC`.
        timezone: nil,
        request_options: {}
      )
      end

      # Retrieves activation cohorts for a program. Coverage states distinguish unknown values
      # from zeroes.
      sig do
        params(
          id: String,
          cohort_from: Integer,
          cohort_to: Integer,
          cohort_interval:
            GrowsurfRuby::CampaignRetrieveActivationAnalyticsParams::CohortInterval::OrSymbol,
          observation_window_days:
            GrowsurfRuby::CampaignRetrieveActivationAnalyticsParams::ObservationWindowDays::OrInteger,
          timezone: String,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::Models::CampaignActivationAnalyticsResponse)
      end
      def retrieve_activation_analytics(
        id,
        cohort_from: nil,
        cohort_to: nil,
        cohort_interval: nil,
        observation_window_days: nil,
        timezone: nil,
        request_options: {}
      )
      end

      # Decides a pending application. Set `status` to `APPROVED` to enroll the applicant
      # (this creates the participant, or upgrades an existing participant with the same
      # email), or to `DENIED` with an optional `rejectionReason`. A denied applicant may
      # reapply after the program's reapplication cooldown; send an earlier
      # `reapplyAllowedAt` (without `status`) to shorten that wait for one applicant.
      # Provide exactly one of `status` or `reapplyAllowedAt`. Denial-only fields are
      # only valid with `status` set to `DENIED`. Approval is idempotent: repeating it
      # returns the same participant.
      sig do
        params(
          application_id: String,
          id: String,
          allow_immediate_reapply: T::Boolean,
          reapply_allowed_at: Integer,
          rejection_reason: String,
          review_note: String,
          status:
            GrowsurfRuby::CampaignReviewAffiliateApplicationParams::Status::OrSymbol,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::AffiliateApplication)
      end
      def review_affiliate_application(
        # Affiliate application ID.
        application_id,
        # GrowSurf program ID.
        id:,
        # Only valid when `status` is `DENIED`; let the applicant reapply right away.
        allow_immediate_reapply: nil,
        # For an already-denied application, move the reapplication window to this earlier
        # time, in Unix milliseconds. Send without `status`.
        reapply_allowed_at: nil,
        # Short reason recorded with a denial. Only valid when `status` is `DENIED`.
        # Maximum 255 characters.
        rejection_reason: nil,
        # Private note recorded with a denial. Only valid when `status` is `DENIED`; never
        # shown to the applicant. Maximum 500 characters.
        review_note: nil,
        # The decision. `APPROVED` enrolls the applicant as an affiliate; `DENIED` closes
        # the application.
        status: nil,
        request_options: {}
      )
      end

      # Revokes a pending invite. Its emailed accept link stops working immediately.
      sig do
        params(
          invite_id: String,
          id: String,
          request_options: GrowsurfRuby::RequestOptions::OrHash
        ).returns(GrowsurfRuby::AffiliateInvite)
      end
      def revoke_affiliate_invite(
        # Affiliate invite ID.
        invite_id,
        # GrowSurf program ID.
        id:,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: GrowsurfRuby::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
