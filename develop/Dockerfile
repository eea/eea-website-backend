FROM eeacms/eea-website-backend

# The base image runs as the non-root plone user (500:500); installing
# packages needs root, so switch back to it for the build steps.
USER root

RUN runDeps="vim tmux mc" \
 && apt-get update \
 && apt-get install -y --no-install-recommends $runDeps \
 && apt-get clean \
 && rm -rf /var/lib/apt/lists/*

COPY sources.ini /app/

RUN bin/pip install "mxdev>=3.0.0" \
 && bin/mxdev -c sources.ini \
 && bin/pip install -r requirements-mxdev.txt \
 && find /app -not -user plone -exec chown plone:plone {} \+

USER 500:500
