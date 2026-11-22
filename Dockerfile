FROM hetsh/alpine:20260805-13
ARG LAST_UPGRADE="2026-11-22T08:31:25+01:00"
RUN apk upgrade --no-cache && \
	apk add --no-cache \
		gitea=28.3.0-r1 \
		openssh=10.6_p2-r0

# App user
ARG APP_UID=1360
ARG APP_GID="$APP_UID"
ARG APP_USER="gitea"
ARG APP_GROUP="$APP_USER"
ARG DATA_DIR="/gitea"
RUN deluser \
		--remove-home \
		"$APP_USER" && \
	adduser \
		--disabled-password \
		--uid "$APP_UID" \
		--home "$DATA_DIR" \
		--gecos "$APP_USER" \
		--shell /bin/ash \
		"$APP_USER"

USER "$APP_USER"
WORKDIR "$DATA_DIR"
ENV GITEA_CUSTOM="$DATA_DIR" \
	GITEA_WORK_DIR="$DATA_DIR"
ENTRYPOINT ["gitea", "--config", "config/app.ini", "web"]
