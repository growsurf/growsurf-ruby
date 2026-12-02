# typed: strong

module GrowsurfRuby
  module Resources
    class Campaign
      class Participant
        # Retrieves a single participant by GrowSurf participant ID or email address.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(GrowsurfRuby::Campaign::CampaignParticipant)
        end
        def retrieve(
          # GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # GrowSurf program ID.
          id:,
          request_options: {}
        )
        end

        # Updates a participant by GrowSurf participant ID or email address. For affiliate
        # programs, set `affiliateStatus` to `APPROVED`, `SUSPENDED`, or `BANNED`.
        # `APPROVED` enrolls the participant as an affiliate. `SUSPENDED` and `BANNED`
        # require an existing affiliate. This endpoint does not accept `isAffiliate`, and
        # affiliate enrollment cannot be removed through REST.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            affiliate_status:
              GrowsurfRuby::Campaign::ParticipantUpdateParams::AffiliateStatus::OrSymbol,
            email: String,
            first_name: String,
            group_id: T.nilable(String),
            language: T.nilable(GrowsurfRuby::Campaign::Language::OrSymbol),
            last_name: String,
            metadata: T::Hash[Symbol, T.anything],
            notes: String,
            referral_status:
              GrowsurfRuby::Campaign::ParticipantUpdateParams::ReferralStatus::OrSymbol,
            referred_by: String,
            unsubscribed: T::Boolean,
            vanity_keys: T::Array[String],
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(GrowsurfRuby::Campaign::CampaignParticipant)
        end
        def update(
          # Path param: GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # Path param: GrowSurf program ID.
          id:,
          # Body param: Affiliate programs only. Sets the affiliate status. `APPROVED` also
          # enrolls a participant who is not yet an affiliate. `SUSPENDED` and `BANNED`
          # are rejected for non-affiliates.
          affiliate_status: nil,
          # Body param
          email: nil,
          # Body param
          first_name: nil,
          group_id: nil,
          # Body param: The language of the participant's portal and program emails. Must be
          # one of the program's languages (see `languages` in the program options). Send the
          # base language or `null` to use the program's base language.
          language: nil,
          # Body param
          last_name: nil,
          # Body param: Shallow custom metadata object.
          metadata: nil,
          # Body param: Freeform internal notes about the participant (internal only, never
          # exposed to participants).
          notes: nil,
          # Body param
          referral_status: nil,
          # Body param
          referred_by: nil,
          # Body param
          unsubscribed: nil,
          # Body param
          vanity_keys: nil,
          request_options: {}
        )
        end

        # Removes participant access immediately by GrowSurf participant ID or email address. Related record cleanup completes automatically. Do not repeat a successful deletion to finish cleanup. A `202` response includes pending analytics erasure details.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(GrowsurfRuby::Models::Campaign::ParticipantDeleteResponse)
        end
        def delete(
          # GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # GrowSurf program ID.
          id:,
          request_options: {}
        )
        end

        # Deletes a list of participants from a program in one request. Each entry in
        # `participants` is a GrowSurf participant ID or an email address (mixed lists are
        # allowed). Up to `200` entries per request — chunk larger lists across multiple
        # calls. The response reports a per-row `status` for every submitted entry, so a
        # `200` can include rows that were `NOT_FOUND` or failed. Deletion is permanent. Successful rows lose participant access immediately; related record cleanup completes automatically, subject to required financial record retention. A `202` response also includes `analyticsErasure` when analytics erasure is pending.
        sig do
          params(
            id: String,
            participants: T::Array[String],
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(
            GrowsurfRuby::Models::Campaign::ParticipantBulkDeleteResponse
          )
        end
        def bulk_delete(
          # GrowSurf program ID.
          id,
          # GrowSurf participant IDs and/or email addresses to delete. Mixed entries are
          # allowed.
          participants:,
          request_options: {}
        )
        end

        # Moves a list of participants to a group, or to Default with `groupId: null`.
        # Each entry in `participants` is a GrowSurf participant ID or an email address
        # (mixed lists are allowed). Up to `200` entries per request. The response reports
        # a per-row `status` for every submitted entry, so a `200` can include rows that
        # were `NOT_FOUND`. All found participants move together: if the move fails, no one
        # moves. A move is a manual placement, so the group's email and domain rules do not
        # override it later, and it removes the participant from any other group's
        # `PARTICIPANT` rules. A move applies to new referrals only. Rewards already earned
        # keep their amounts. An ID that is not a group in this program returns `400`.
        sig do
          params(
            id: String,
            participants: T::Array[String],
            group_id: T.nilable(String),
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(GrowsurfRuby::Models::Campaign::ParticipantBulkMoveResponse)
        end
        def bulk_move(
          # GrowSurf program ID.
          id,
          # GrowSurf participant IDs and/or email addresses to move. Mixed entries are
          # allowed. 1 to 200 entries.
          participants:,
          # The group to move them to (`grp_…`), or `nil` for Default.
          group_id:,
          request_options: {}
        )
        end

        # Adds a new participant to the program. If the email already exists, the existing
        # participant is returned unchanged. One exception: if that participant claimed an
        # offer in the Claim Offer Popup and the signup is not complete yet, this call completes
        # the signup with the original referrer and saves any non-blank `firstName`,
        # `lastName`, and `metadata` you send. For affiliate programs, set `isAffiliate` to
        # `true` to enroll a new participant as an approved affiliate or `false` to create
        # a non-affiliate. If you omit `isAffiliate`, a valid `referredBy` creates a
        # referred non-affiliate; without a valid referrer, the new participant is enrolled
        # as an approved affiliate. You can send a valid `referredBy` with
        # `isAffiliate: true` to keep the referral attribution and enroll the participant
        # as an affiliate.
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
          ).returns(GrowsurfRuby::Campaign::CampaignParticipant)
        end
        def add(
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
          # Affiliate programs only. Controls affiliate enrollment for a new participant.
          # `true` enrolls the participant with `affiliateStatus: APPROVED`; `false`
          # creates a non-affiliate without `affiliateStatus`. Existing participants are
          # returned unchanged.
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
          referred_by: nil,
          request_options: {}
        )
        end

        # **Affiliate programs only.** Retrieves a paged list of commissions earned by a
        # participant.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            limit: Integer,
            next_id: String,
            status:
              GrowsurfRuby::Campaign::ParticipantListCommissionsParams::Status::OrSymbol,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(GrowsurfRuby::ParticipantCommissionList)
        end
        def list_commissions(
          # Path param: GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # Path param: GrowSurf program ID.
          id:,
          # Query param: Number of results to return. Maximum 100.
          limit: nil,
          # Query param: ID to start the next paged result set with.
          next_id: nil,
          # Query param: Participant commission status.
          status: nil,
          request_options: {}
        )
        end

        # **Affiliate programs only.** Retrieves a paged list of payouts that belong to a
        # participant.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            limit: Integer,
            next_id: String,
            status:
              GrowsurfRuby::Campaign::ParticipantListPayoutsParams::Status::OrSymbol,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(GrowsurfRuby::ParticipantPayoutList)
        end
        def list_payouts(
          # Path param: GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # Path param: GrowSurf program ID.
          id:,
          # Query param: Number of results to return. Maximum 100.
          limit: nil,
          # Query param: ID to start the next paged result set with.
          next_id: nil,
          # Query param: Participant payout status.
          status: nil,
          request_options: {}
        )
        end

        # Retrieves referrals and email invites made by a participant.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            desc: T::Boolean,
            email: String,
            first_name: String,
            last_name: String,
            limit: Integer,
            next_id: String,
            offset: Integer,
            referral_status: GrowsurfRuby::Campaign::ReferralStatus::OrSymbol,
            sort_by:
              GrowsurfRuby::Campaign::ParticipantListReferralsParams::SortBy::OrSymbol,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(GrowsurfRuby::ReferralList)
        end
        def list_referrals(
          # Path param: GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # Path param: GrowSurf program ID.
          id:,
          # Query param: Return results in descending order when true.
          desc: nil,
          # Query param: URL-encoded email value to filter referral results.
          email: nil,
          # Query param: First name value to filter results.
          first_name: nil,
          # Query param: Last name value to filter results.
          last_name: nil,
          # Query param: Number of results to return. Maximum 100.
          limit: nil,
          # Query param: ID to start the next paged result set with.
          next_id: nil,
          # Query param: Offset number used to skip through a result set.
          offset: nil,
          # Query param
          referral_status: nil,
          # Query param: Field used to sort referral results.
          sort_by: nil,
          request_options: {}
        )
        end

        # Retrieves a paged list of rewards earned by a participant.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            limit: Integer,
            next_id: String,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(
            GrowsurfRuby::Models::Campaign::ParticipantListRewardsResponse
          )
        end
        def list_rewards(
          # Path param: GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # Path param: GrowSurf program ID.
          id:,
          # Query param: Number of results to return. Maximum 100.
          limit: nil,
          # Query param: ID to start the next paged result set with.
          next_id: nil,
          request_options: {}
        )
        end

        # **Affiliate programs only.** Records a sale made by a referred customer and
        # generates affiliate commissions for their referrer when applicable. Requires at
        # least one transaction identifier (externalId, transactionId, orderId, paymentId,
        # invoiceId, paymentIntentId, or chargeId) so repeated requests can be
        # de-duplicated — without one, a resent sale would create a second commission.
        # Reuse the same identifier(s) when refunding.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            currency: String,
            gross_amount: Integer,
            amount_cash_net: Integer,
            amount_paid: Integer,
            charge_id: String,
            customer_id: String,
            description: String,
            external_id: String,
            invoice_id: String,
            invoice_subtotal_excluding_tax: Integer,
            invoice_total: Integer,
            invoice_total_excluding_tax: Integer,
            net_amount: Integer,
            order_id: String,
            paid_at: Integer,
            payment_id: String,
            payment_intent_id: String,
            subscription_id: String,
            tax_amount: Integer,
            total_tax_amount: Integer,
            total_tax_amounts: T::Array[T::Hash[Symbol, T.anything]],
            total_taxes: T::Array[T::Hash[Symbol, T.anything]],
            transaction_id: String,
            payment_provider: GrowsurfRuby::Campaign::ParticipantRecordTransactionParams::PaymentProvider::OrSymbol,
            test_mode: T::Boolean,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(
            GrowsurfRuby::Models::Campaign::ParticipantRecordTransactionResponse::Variants
          )
        end
        def record_transaction(
          # Path param: GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # Path param: GrowSurf program ID.
          id:,
          # Body param
          currency:,
          # Body param
          gross_amount:,
          # Body param
          amount_cash_net: nil,
          # Body param
          amount_paid: nil,
          # Body param
          charge_id: nil,
          # Body param
          customer_id: nil,
          # Body param
          description: nil,
          # Body param
          external_id: nil,
          # Body param
          invoice_id: nil,
          # Body param
          invoice_subtotal_excluding_tax: nil,
          # Body param
          invoice_total: nil,
          # Body param
          invoice_total_excluding_tax: nil,
          # Body param
          net_amount: nil,
          # Body param
          order_id: nil,
          # Body param
          paid_at: nil,
          # Body param
          payment_id: nil,
          # Body param
          payment_intent_id: nil,
          # Body param
          subscription_id: nil,
          # Body param
          tax_amount: nil,
          # Body param
          total_tax_amount: nil,
          # Body param
          total_tax_amounts: nil,
          # Body param
          total_taxes: nil,
          # Body param
          transaction_id: nil,
          payment_provider: nil,
          test_mode: nil,
          request_options: {}
        )
        end

        # **Affiliate programs only.** Records an amendment (refund, partial refund,
        # refund cancellation, or chargeback) against a previously recorded transaction
        # and reverses or adjusts the referrer's commission. The inverse of Record
        # Affiliate Transaction. Identify the original transaction with the same
        # identifier(s) you sent when recording it. Commissions already paid out to the
        # affiliate are not clawed back. The amendment still updates the sale revenue used
        # in program reporting; full refunds and chargebacks also update tax reporting.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            amendment_type:
              GrowsurfRuby::Campaign::ParticipantRefundTransactionParams::AmendmentType::OrSymbol,
            amount: Integer,
            amount_refunded: Integer,
            charge_id: String,
            currency: String,
            description: String,
            external_id: String,
            invoice_id: String,
            order_id: String,
            payment_id: String,
            payment_intent_id: String,
            refund_amount: Integer,
            refund_id: String,
            refund_status: String,
            transaction_id: String,
            payment_provider: GrowsurfRuby::Campaign::ParticipantRefundTransactionParams::PaymentProvider::OrSymbol,
            test_mode: T::Boolean,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(
            GrowsurfRuby::Models::Campaign::ParticipantRefundTransactionResponse
          )
        end
        def refund_transaction(
          # Path param: GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # Path param: GrowSurf program ID.
          id:,
          # Body param
          amendment_type: nil,
          # Body param
          amount: nil,
          # Body param
          amount_refunded: nil,
          # Body param
          charge_id: nil,
          # Body param
          currency: nil,
          # Body param
          description: nil,
          # Body param
          external_id: nil,
          # Body param
          invoice_id: nil,
          # Body param
          order_id: nil,
          # Body param
          payment_id: nil,
          # Body param
          payment_intent_id: nil,
          # Body param
          refund_amount: nil,
          # Body param
          refund_id: nil,
          # Body param
          refund_status: nil,
          # Body param
          transaction_id: nil,
          payment_provider: nil,
          test_mode: nil,
          request_options: {}
        )
        end

        # Sends email invites on behalf of a participant to a list of email addresses.
        # Sending invites via the API requires a **verified custom email domain** on the
        # program. Until one is verified, it returns `success: false`.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            email_addresses: T::Array[String],
            message_text: String,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(
            GrowsurfRuby::Models::Campaign::ParticipantSendInvitesResponse
          )
        end
        def send_invites(
          # Path param: GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # Path param: GrowSurf program ID.
          id:,
          # Body param
          email_addresses:,
          # Body param
          message_text:,
          request_options: {}
        )
        end

        # Triggers referral credit for an existing referred participant by GrowSurf
        # participant ID or email address. Optionally pass `delayInDays` to hold the
        # credit for a number of days before it is awarded (for example, to cover your own
        # refund window). A delayed trigger can be cancelled before it is awarded with the
        # Cancel delayed referral trigger request (DELETE on this same path).
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            delay_in_days: Integer,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(
            GrowsurfRuby::Models::Campaign::ParticipantTriggerReferralResponse
          )
        end
        def trigger_referral(
          # Path param: GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # Path param: GrowSurf program ID.
          id:,
          # Body param: Number of whole days to hold referral credit before it is awarded.
          # Useful for honoring a refund window before crediting a referrer. Omit this field
          # to award credit immediately. The credit is awarded automatically once the delay
          # elapses, and can be cancelled before then with the Cancel delayed referral
          # trigger request. From `0` to `90`; `0` awards credit immediately.
          delay_in_days: nil,
          request_options: {}
        )
        end

        # Cancels a pending delayed referral trigger for a participant (the companion to a
        # delayed Trigger referral request). Use this to undo a scheduled referral credit
        # before it is awarded, for example when a refund occurs inside your refund
        # window. If the participant has no pending delayed trigger, `success` is returned
        # as `false`.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(
            GrowsurfRuby::Models::Campaign::ParticipantCancelDelayedReferralResponse
          )
        end
        def cancel_delayed_referral(
          # GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # GrowSurf program ID.
          id:,
          request_options: {}
        )
        end

        # Sends an email to a participant. Provide EITHER `emailType` to trigger one of
        # the program's configured email templates, OR `subject` + `body` for a free-form
        # email. Free-form emails are sent with the same compliance handling (company
        # name, postal address, and an unsubscribe link are added automatically, and
        # unsubscribed participants are suppressed). Sending requires the team to be
        # verified by GrowSurf. Requires a **verified custom email domain** on the program
        # (which can be completed in *Program Editor > 3. Emails > Email Settings*).
        # Returns `400` until one is verified. Returns `400` while the program's emails
        # are paused because too many emails bounced or were marked as spam. Goal,
        # winner, commission, and payout emails still send. Resume emails in
        # *Program Editor > 3. Emails*. The email is accepted for delivery.
        # `welcomeNonReferred` can only be sent to advocates or approved, enrolled affiliates in a
        # program that has not ended. Returns `400` for other recipients.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            body: String,
            email_type: String,
            preheader: String,
            subject: String,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(GrowsurfRuby::Models::Campaign::ParticipantEmailResponse)
        end
        def email(
          # Path param: GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # Path param: GrowSurf program ID.
          id:,
          # Body param: HTML body for a free-form email. When `settings.design.layoutMode` is `INLINE`, include `{{emailFooter}}` in the body; `{{emailHeader}}` is optional. You can personalize it with
          # dynamic text, inserting `{{...}}` tokens like `{{firstName}}` or `{{shareUrl}}`.
          # See [Guide to using dynamic text in GrowSurf emails](https://support.growsurf.com/article/213-guide-to-using-dynamic-text-in-growsurf-emails).
          body: nil,
          # Body param: The program email template to trigger (template mode). Send the
          # camelCase email-type key. The available types depend on the program type;
          # the template's `isEnabled` setting controls automatic sends only. This
          # endpoint can trigger any sendable template. System and transactional types
          # (login link, payout destination confirmation, tax notifications), the invite
          # email, and the follow-up reminder cannot be sent. Referral programs:
          # `welcomeNonReferred`, `referralLinkViewedFirstTime`, `referralLinkUsed`,
          # `referredSignup`, `welcomeReferred`, `offerClaimed`, `goalAchieved`,
          # `campaignEndedWinners`, `campaignEndedNonWinners`, `progressUpdateMonthly`.
          # Affiliate programs: `welcomeNonReferred`, `referralLinkViewedFirstTime`,
          # `referredSignup`, `offerClaimed`, `commissionGenerated`,
          # `commissionAdjusted`, `payoutPending`, `payoutSentSuccess`,
          # `progressUpdateMonthly`.
          email_type: nil,
          # Body param: Optional preheader text for a free-form email.
          preheader: nil,
          # Body param: Subject line for a free-form email. Supports dynamic text
          # (`{{...}}` tokens), the same as the body.
          subject: nil,
          request_options: {}
        )
        end

        # Returns a participant's activity logs, most recent first (offset/limit
        # paginated).
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            limit: Integer,
            offset: Integer,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(
            GrowsurfRuby::Models::Campaign::ParticipantActivityLogsResponse
          )
        end
        def list_activity_logs(
          # Path param: GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # Path param: GrowSurf program ID.
          id:,
          # Query param: Number of logs to return (1–100, default 20).
          limit: nil,
          # Query param: Number of logs to skip.
          offset: nil,
          request_options: {}
        )
        end

        # Retrieves analytics for a single participant — all-time engagement counters, leaderboard
        # ranks, and per-channel share counts (plus affiliate revenue, commission, and payout
        # metrics for affiliate programs). Pass `include=email` for `sent` (accepted for
        # delivery), `delivered`, `opened`, `clicked`, `bounced`, and `spamComplaints` metrics
        # attributed to this participant, including invitations they sent. Use
        # `include=email,series` to include the same counts in each UTC series bucket. `days`,
        # `startDate`, and `endDate` filter only the optional `series` and `email` data. They do
        # not filter the top-level `analytics`, `ranks`, or `shareCount` values.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            days: Integer,
            end_date: Integer,
            include: String,
            interval:
              GrowsurfRuby::Campaign::ParticipantRetrieveAnalyticsParams::Interval::OrSymbol,
            start_date: Integer,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(
            GrowsurfRuby::Models::Campaign::ParticipantAnalyticsResponse
          )
        end
        def retrieve_analytics(
          # GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # GrowSurf program ID.
          id:,
          # Last number of days for optional `series` and `email` analytics. Defaults to 365.
          # Maximum 1825. Does not filter the top-level all-time totals.
          days: nil,
          # End of a custom `series` and `email` analytics window as a Unix timestamp in
          # milliseconds. Set it together with `startDate`. Does not filter the top-level
          # all-time totals.
          end_date: nil,
          # Comma-separated optional data. `series` returns this participant's own activity per
          # period; `email` returns `sent`, `delivered`, `opened`, `clicked`, `bounced`,
          # `spamComplaints`, and per-email-type metrics attributed to the participant for the
          # requested analytics window (including invitations they sent). Request both in either
          # order to add email counts to every series item for emails sent during that period.
          # Only documented tokens are accepted; an unknown token returns `400`.
          include: nil,
          # Bucket size for the `series` (only used when `include` contains `series`). Defaults to
          # `day`.
          interval: nil,
          # Start of a custom `series` and `email` analytics window as a Unix timestamp in
          # milliseconds. Set it together with `endDate`. Does not filter the top-level
          # all-time totals.
          start_date: nil,
          request_options: {}
        )
        end

        # Returns a participant's payout-destination status across every payout provider
        # enabled for the program (PayPal and/or Wise). For each provider it reports the
        # current status, the confirmed claim email, the legal recipient type, and — when a
        # delivery bounced or a recipient was invalidated — the repair reason.
        # `activeProvider` is the provider that currently gets paid, or `null` until the
        # participant confirms one.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(
            GrowsurfRuby::Models::Campaign::ParticipantGetPayoutDestinationResponse
          )
        end
        def get_payout_destination(
          # GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # GrowSurf program ID.
          id:,
          request_options: {}
        )
        end

        # Sends the participant a one-time link to confirm their payout destination for
        # the chosen provider. Only the participant can open the link and confirm — this
        # endpoint just triggers the message. The provider must be enabled for the
        # program.
        sig do
          params(
            participant_id_or_email: String,
            id: String,
            provider:
              GrowsurfRuby::Campaign::ParticipantRequestPayoutDestinationConfirmationParams::Provider::OrSymbol,
            request_options: GrowsurfRuby::RequestOptions::OrHash
          ).returns(
            GrowsurfRuby::Models::Campaign::ParticipantRequestPayoutDestinationConfirmationResponse
          )
        end
        def request_payout_destination_confirmation(
          # Path param: GrowSurf participant ID or unencoded participant email address (the SDK encodes it automatically).
          participant_id_or_email,
          # Path param: GrowSurf program ID.
          id:,
          # Body param: The payout provider the participant should confirm a destination for. `VENMO` uses a confirmed email and is available only when connected PayPal Payouts and payout-email confirmation are enabled in a USD program. Venmo recipients must be in the United States.
          provider:,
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
end
