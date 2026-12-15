# frozen_string_literal: true

module GrowsurfRuby
  module Resources
    class Campaign
      class Design
        # Retrieves a program's configured design fields: the dashboard Program Editor's **Design**
        # tab plus the payout-destination confirmation page copy configured from payout integration
        # cards. This includes the GrowSurf window layout, header, share channels and invites,
        # signup form, Resources presentation, portal and landing pages, theme styling, and referral
        # or affiliate summary and status sections. `referredExperience` includes the Claim Offer Popup for both program
        # types, with its colors under `theme.referredExperienceOfferPopup`. `widget` is the website
        # widget shown in a corner of your own site, with its colors under `theme.widget`;
        # both of its audience switches start off, so a program shows nothing until you turn one
        # on. `trafficInsights` is the participant Traffic report; it starts on for new affiliate
        # programs and hidden for referral programs, and `GET` returns every setting with its
        # default copy.
        # `participantAvatarStyle` is `CHARACTERS`, `INITIALS`, `ANIMALS`, or `GRADIENT`; missing or
        # unknown values mean `INITIALS`. `visualStyle` is `GLOW`, `CLEAN`, `FLAT`, `ROUND`, `TINT`,
        # or `GLASS`, and is omitted when the program has no saved Style.
        # `payoutDestinationConfirmation` is omitted when no confirmation fields are stored. Stored
        # `null` fields are returned as `null`; omitted and `null` fields use localized defaults.
        #
        # @overload retrieve(id, request_options: {})
        #
        # @param id [String] GrowSurf program ID.
        #
        # @param request_options [GrowsurfRuby::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Hash{Symbol=>Object}]
        def retrieve(id, params = {})
          @client.request(
            method: :get,
            path: ["campaign/%1$s/design", id],
            model: GrowsurfRuby::Internal::Type::HashOf[GrowsurfRuby::Internal::Type::Unknown],
            options: params[:request_options]
          )
        end

        # Updates a program's design configuration, including the payout-destination confirmation
        # page copy, the Claim Offer Popup under `referredExperience`, the website widget under
        # `widget`, and the participant Traffic report under `trafficInsights` (its labels cannot be
        # blank). Only the fields you send
        # are changed;
        # anything you leave out is untouched (arrays such as `signup.fields` replace wholesale).
        # Unknown fields, fields not available for the program type, and invalid values return a
        # `400`. Landing-page custom code and JavaScript are not editable via the API.
        # Changes to participant email content are checked before saving. Rejected content
        # returns `400` and is not saved. A concurrent edit can return `409`; reload the
        # program before retrying.
        #
        # @overload update(id, body, request_options: {})
        #
        # @param id [String] GrowSurf program ID.
        #
        # @param body [Hash{Symbol=>Object}] Partial design configuration to merge. `resources`
        #   accepts `isPublicDisplayed`, `title`, `viewResourcesLinkText`, `backLinkText`,
        #   `copyButtonText`, `copiedText`, `emptyState`, and `icon` (`type`: `DEFAULT`, `IMAGE`, or `NONE`, plus
        #   `imageUrl` for `IMAGE`). `emptyStateGraphic` accepts `type` (`DEFAULT`, `IMAGE`, `NONE`),
        #   a starter `key`, and `imageUrl`. Resource items use the Program Resources operations.
        #   `referredExperience.offerPopupFields` replaces all visible Claim Offer fields.
        #   Send 1–53 fields in display order. Include exactly one required `email` field.
        #   Use `text` for `email`, `firstName`, and `lastName`.
        #
        # @param request_options [GrowsurfRuby::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Hash{Symbol=>Object}]
        def update(id, body, params = {})
          @client.request(
            method: :patch,
            path: ["campaign/%1$s/design", id],
            body: body,
            model: GrowsurfRuby::Internal::Type::HashOf[GrowsurfRuby::Internal::Type::Unknown],
            options: params[:request_options]
          )
        end

        # @api private
        #
        # @param client [GrowsurfRuby::Client]
        def initialize(client:)
          @client = client
        end
      end
    end
  end
end
