import Component from "@glimmer/component";
import { service } from "@ember/service";
import UserLink from "discourse/components/user-link";
import avatar from "discourse/helpers/avatar";
import icon from "discourse/helpers/d-icon";
import formatDate from "discourse/helpers/format-date";
import { apiInitializer } from "discourse/lib/api";
import { i18n } from "discourse-i18n";

class ReplyCountIcon extends Component {
  @service site;

  <template>
    {{#if this.site.mobileView}}
      {{icon "far-comment-dots"}}
    {{/if}}
  </template>
}

class MobileAvatar extends Component {
  @service site;

  <template>
    {{#if this.site.mobileView}}
      <UserLink
        @ariaLabel={{i18n
          "latest_poster_link"
          username=@outletArgs.topic.creator.username
        }}
        @username={{@outletArgs.topic.creator.username}}
      >
        {{avatar @outletArgs.topic.creator imageSize="large"}}
      </UserLink>
    {{/if}}
  </template>
}

class LatestPosterAndTime extends Component {
  @service site;

  <template>
    {{#if this.site.mobileView}}
      <span class="latest-poster-and-time__container">
        <span class="latest-poster-and-time">
          {{#if @outletArgs.topic.replyCount}}
            <a
              href={{@outletArgs.topic.lastPostUrl}}
              aria-label={{i18n
                "latest_poster_link"
                username=@outletArgs.topic.lastPosterUser.username
              }}
              data-user-card={{@outletArgs.topic.lastPosterUser.username}}
            >{{avatar @outletArgs.topic.lastPosterUser imageSize="small"}}</a>
          {{else}}
            {{icon "far-clock"}}
          {{/if}}

          <span title={{@outletArgs.topic.bumpedAtTitle}} class="age activity">
            <a href={{@outletArgs.topic.lastPostUrl}}>{{formatDate
                @outletArgs.topic.bumpedAt
                format="tiny"
                noTitle="true"
              }}</a>
          </span>
        </span>
      </span>
    {{/if}}
  </template>
}

export default apiInitializer((api) => {
  api.renderInOutlet("topic-list-before-reply-count", ReplyCountIcon);
  api.renderInOutlet("topic-list-item-mobile-avatar", MobileAvatar);
  api.renderInOutlet("topic-list-after-category", LatestPosterAndTime);
});
