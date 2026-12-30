# Changelog


## [6.1.7-9](https://github.com/eea/eea-website-backend/releases/tag/6.1.7-9) - 2026-12-30T01:24:06Z

### Dependency updates

##### [eea.genai.blocks](https://github.com/eea/eea.genai.blocks/releases): 1.0 ~ 1.1

* Feature: contribute a block AI toggle to the shared GenAI controlpanel and
  expose the generation-capable block types from the registered block
  knowledge, so the editor offers AI only where the backend supports it.
* Change: refuse ``@llm-generate-blocks`` and ``@llm-rewrite-blocks`` with 403
  when the GenAI master switch or the block toggle is off, instead of failing
  with 500 inside the agent.
* Change: block AI is enabled by default once the add-on is installed, which is
  the act that opts in; the toggle defaults to off while the profile records
  are missing, and the global GenAI switch still gates every call.
* Add: uninstall profile removing the block AI registry record.

##### [eea.genai.core](https://github.com/eea/eea.genai.core/releases): 1.3 ~ 1.4

* Change: Skip GenAI settings sections whose registry records are missing
  [razvanMiu]

##### [eea.genai.summary](https://github.com/eea/eea.genai.summary/releases): 2.1 ~ 2.2

* Change: refuse ``@llm-summary`` and ``@llm-summary-batch`` with 403 when the
  GenAI master switch is off, instead of failing with 500 inside the agent.
* Fix: ``@llm-summary`` honours the per-content ``allow_llm_summary`` opt-out;
  it was only applied by the batch endpoint.


## [6.1.7-8](https://github.com/eea/eea-website-backend/releases/tag/6.1.7-8) - 2026-12-25T01:56:23Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-5 ~ 6.1.7-6 

##### eeacms/plone-backend:[6.1.7-6](https://github.com/eea/plone-backend/releases/tag/6.1.7-6)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.7 ~ 1.8


## [6.1.7-7](https://github.com/eea/eea-website-backend/releases/tag/6.1.7-7) - 2026-12-23T20:11:56Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-4 ~ 6.1.7-5 

##### eeacms/plone-backend:[6.1.7-5](https://github.com/eea/plone-backend/releases/tag/6.1.7-5)
###### Dependency updates

###### [eea.api.controlpanel](https://github.com/eea/eea.api.controlpanel/releases): 1.4 ~ 1.5

* Fix: Replace ``pkg_resources`` with ``importlib.metadata`` in ``@system``
 endpoint for Python 3.13 / setuptools compatibility.
 [avoinea]
* Change: Bump ``betterleaks-action`` to ``v0.3.0``.
 [avoinea]

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 8.5 ~ 9.0

* Breaking: Remove legacy captcha browser views and REST API endpoints and add
 upgrade step to clean up legacy captcha registry records.
 [jladage, avoinea]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 14.3 ~ 14.4

* Bug fix: working copies of folderish content get a complete "Initial
 version". Reverting a working copy to it no longer empties it and no longer
 makes Apply fail with "Unauthorized" - refs #311249
 [dobri1408]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 14.0 ~ 15.0

* Breaking: Move Flourish visualization browser views and FTI to ``eea.website.policy``.
  [jladage, avoinea]

##### [eea.website.policy](https://github.com/eea/eea.website.policy/releases): 4.6 ~ 5.0

* Breaking: Require ``eea.kitkat >= 9.0`` and ``eea.api.dataconnector >= 15.0``.
  [eea]
* Feature: Move Friendly Captcha control panel and ``@captchaverify`` /
  ``@captchakey`` REST API services from ``eea.kitkat`` (with settings
  migration upgrade step, 5s default timeout, and request/response validation)
  and Flourish visualization views and FTI from ``eea.api.dataconnector``
  (with request timeouts, size limits, and path/content-type validation),
  scoped to ``IEeaWebsitePolicyLayer``.
  [avoinea - refs #312338]


## [6.1.7-6](https://github.com/eea/eea-website-backend/releases/tag/6.1.7-6) - 2026-12-23T01:55:11Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-3 ~ 6.1.7-4 

##### eeacms/plone-backend:[6.1.7-4](https://github.com/eea/plone-backend/releases/tag/6.1.7-4)
###### Internal

- ci(betterleaks): use the shared EEA action and add a weekly history audit - [valentinab25 - [`a936721`](https://github.com/eea/plone-backend/commit/a9367219cf93758c8e87a1cc483427b1724c104f)]

### Internal

- ci(betterleaks): use the shared EEA action and add a weekly history audit - [valentinab25 -  [`5ca5557`](https://github.com/eea/eea-website-backend/commit/5ca55572f5b0023a7ef9acac59e605c0a04d650b)]

## [6.1.7-5](https://github.com/eea/eea-website-backend/releases/tag/6.1.7-5) - 2026-12-22T19:23:43Z

### Internal

- chore: build and push amd64+arm64 images from Jenkins on one agent

One docker agent for the whole job, no Rancher 1 upgrade stage, and the
devel image (when DEVEL_IMAGE is set) pushed multi-arch as :latest.

The GitHub Actions arm64 image workflow is removed: Jenkins builds both architectures. - [valentinab25 -  [`2836310`](https://github.com/eea/eea-website-backend/commit/28363109758563cc06e87ab9060f293d73218374)]

## [6.1.7-4](https://github.com/eea/eea-website-backend/releases/tag/6.1.7-4) - 2026-12-18T00:44:48Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 13.0 ~ 14.0

* Fix: Move the ``eea-dataconnector-virtual-ids`` ZCML feature into
  ``meta.zcml`` (included from ``configure.zcml``), reject non-dict/empty/
  multi-statement parsed SQL with ``ValueError`` across connector execution
  and distinct refresh, use unqualified column names on outer ``UNION``
  ``WHERE`` filters, and warn on undeclared stored filters during distinct
  refresh - refs #310349
  [eea]
* Fix: Match numeric cells against string candidates via canonical number text
  in ``queryfilter`` (and format integral floats as integers in
  ``distinct_column_values``), return empty results on CSV virtual pages when
  the pinned ID column is absent, wrap ``GROUP BY``/``HAVING`` and guard empty
  SQL in ``_build_distinct_sql``, apply stored non-ID filters during distinct
  value queries, log dropped pinned-ID overrides, omit upstream endpoint URLs
  from public ``BadGateway``/``GatewayTimeout`` messages, and declare the
  ``eea-dataconnector-virtual-ids`` ZCML feature - refs #310349
  [eea]
* Feature: Merge stored ``data_query`` presets with request filters on virtual
  containers and virtual pages (contexts with ``virtual_id_parameter``):
  ``@connector-data`` endpoints drop the container's ID default while keeping
  other stored presets, request filters add or replace by index except the
  pinned virtual ID on virtual pages, and page expansions keep all stored
  filters including the ID default. Note for IED: this changes stored-filter
  handling on the ``facility`` virtual container while leaving non-virtual
  connector pages unchanged - refs #310349
  [eea]
* Fix: Omit the empty ``data`` placeholder from unexpanded ``connector-data``
  component responses (return ``@id``, ``path``, and ``payload`` only) so
  ``volto-datablocks`` does not cache an empty result and suppress its own
  fetch - refs #310349
  [eea]
* Fix: Pin the virtual page's own ``virtual_id_parameter`` row in canonical
  ``data_query`` (dropping request filters for that index) for both Discodata
  and CSV/file providers so callers can add filters without replacing or
  removing the virtual ID - refs #310349
  [eea]
* Feature: Add public ``distinct_column_values`` helper in
  ``eea.api.dataconnector.adapter`` to fetch paged distinct column values from
  a connector's SQL reusing Discodata timeouts and circuit breakers -
  refs #310349
  [eea]
* Feature: Treat a virtual container's ``virtual_id_parameter`` as an
  implicitly declared parameter for SQL filtering and the ``@connector-data``
  cache key (with explicit ``table*param`` declarations winning), and require
  it on virtual pages while keeping it optional on the container itself -
  refs #310349
  [eea]
* Fix: Allow-list ``@connector-data`` request parameters per provider type
  (declared ``parameters``, ``p``, ``nrOfHits``, and conditional
  ``db_version`` for Discodata; CSV header columns, ``p``, and ``nrOfHits``
  for File/CSV) for execution, cache key, and echoed ``payload``, normalize
  the cache key independently of the echoed payload, and log a one-time
  warning per provider path and parameter name when a dropped Discodata name
  matches a result column - refs #310348
  [razvanMiu]
* Change: Discodata providers with no declared ``parameters`` no longer
  filter by URL or request-body names - refs #310348
  [razvanMiu]
* Change: An undeclared request name that matches a result column no longer
  filters rows - refs #310348
  [razvanMiu]
* Fix: Typed ``name:float`` filters now apply, and parameter names containing
  ``float`` are no longer mangled - refs #310348
  [razvanMiu]
* Fix: File/CSV providers now paginate from URL ``p`` and ``nrOfHits``
  parameters - refs #310348
  [razvanMiu]
* Change: The echoed ``payload`` omits names that are not allowed, except
  ``db_version`` which is always echoed (the client's valid value or
  ``latest``), as before this release. Until ``eea/volto-datablocks#167``
  ships, SSR preload misses (one extra POST per datablock, same backend cache
  entry, no extra Discodata load) for visitors whose URL carries an unallowed
  name and for blocks whose config form carries an undeclared name - refs
  #310348
  [razvanMiu]
* Change: ``extra_conditions`` is no longer accepted from requests (no
  released frontend sent it) - refs #310348
  [razvanMiu]
* Change: The connector's stored ``data_query`` (editor-saved filter) now also
  applies on the classic ``@@provided_data`` table and the
  ``@@download-provider-data`` xlsx export, so they match what the charts
  show - refs #310348
  [razvanMiu]
* Fix: ``db_version`` is accepted only as a single identifier token (letters,
  digits, underscore); non-string, repeated, and other invalid values no
  longer answer 500 and fall back to ``latest`` - refs #310348
  [razvanMiu]
* Fix: Discodata requests use a 5.0s connect and 30.0s read timeout, tuned by
  ``DISCODATA_CONNECT_TIMEOUT``, ``DISCODATA_READ_TIMEOUT`` and
  ``DISCODATA_TIMEOUT``; failures answer 502 and timeouts answer 504 instead
  of returning empty data - refs #310184
  [razvanMiu]
* Fix: A SQL error answered with ``{"errors": ...}`` is logged as a warning and
  cached as empty results - refs #310184
  [razvanMiu]
* Change: provider ``results`` is always an object keyed by column and ``{}``
  when empty - refs #310184
  [razvanMiu]
* Fix: Discodata transport failures and HTTP 5xx answers open a per-endpoint or
  per-statement circuit breaker for 15.0 seconds, tuned by
  ``DISCODATA_CIRCUIT_COOLDOWN`` (``0`` disables them), so one slow statement
  cannot exhaust every connector - refs #310184
  [razvanMiu]


## [6.1.7-3](https://github.com/eea/eea-website-backend/releases/tag/6.1.7-3) - 2026-12-17T01:11:11Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-2 ~ 6.1.7-3 

##### eeacms/plone-backend:[6.1.7-3](https://github.com/eea/plone-backend/releases/tag/6.1.7-3)
###### Internal

- chore: build and push amd64+arm64 images from Jenkins

Jenkins builds with buildx, tests the amd64 image, then pushes one
multi-arch tag (latest on master, the git tag on tags) reusing the
tested amd64 layers. The GitHub Actions arm64 workflow is removed. - [valentinab25 - [`141d9a2`](https://github.com/eea/plone-backend/commit/141d9a2b8273bce1ceb6ea222324c4a3176e05c1)]
- chore: drop QEMU install from Jenkinsfile, the agent registers it - [valentinab25 - [`63ad1a3`](https://github.com/eea/plone-backend/commit/63ad1a3a149ceb2ccc5f9503c808575405933b58)]


## [6.1.7-2](https://github.com/eea/eea-website-backend/releases/tag/6.1.7-2) - 2026-12-16T10:00:38Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.7-1 ~ 6.1.7-2 

##### eeacms/plone-backend:[6.1.7-2](https://github.com/eea/plone-backend/releases/tag/6.1.7-2)
###### Internal

- chore(docker): disable runtime zope.i18n .mo compilation for read-only rootfs (#15) - [Alin Voinea - [`292b5cc`](https://github.com/eea/plone-backend/commit/292b5ccf57fd36842edc2e52883dfade80b16452)]


## [6.1.7-1](https://github.com/eea/eea-website-backend/releases/tag/6.1.7-1) - 2026-12-15T16:02:30Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.6-3 ~ 6.1.7-1 

##### eeacms/plone-backend:[6.1.7-1](https://github.com/eea/plone-backend/releases/tag/6.1.7-1)
###### Plone

###### Upgrade 6.1.6 ~ 6.1.7 

* Plone [6.1.7](https://plone.org/download/releases/6.1.7)

###### Internal

- Upgrade Plone backend to 6.1.7

Base image plone/plone-backend:6.1.7, fixing the 20261215 security
advisories. Verified on the built image: Products.CMFPlone 6.1.7,
Products.CMFEditions 4.0.8, Products.CMFDiffTool 4.0.6, AccessControl 7.9.

Full container test suite: 11/11 passed on the built image. - [Alin Voinea - [`8be5647`](https://github.com/eea/plone-backend/commit/8be5647b877122a3cb9646e60c710f04e9b49546)]


## [6.1.6-4](https://github.com/eea/eea-website-backend/releases/tag/6.1.6-4) - 2026-12-15T14:39:00Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.6-2 ~ 6.1.6-3 

##### eeacms/plone-backend:[6.1.6-3](https://github.com/eea/plone-backend/releases/tag/6.1.6-3)
###### Internal

- ci(jenkins): build, test and push plone-backend image to Docker Hub from Jenkins

On master push eeacms/plone-backend:latest, on tag builds push the git tag,
only after the tests pass. - [valentinab25 - [`627f99c`](https://github.com/eea/plone-backend/commit/627f99c9670813c5c7da9e77f9cd34de414d2a02)]

### Internal

- ci(jenkins): build, test and push eea-website-backend image to Docker Hub from Jenkins

On master push eeacms/eea-website-backend:latest, on tag builds push the git tag,
only after the tests pass. - [valentinab25 -  [`2ff3c31`](https://github.com/eea/eea-website-backend/commit/2ff3c3130ed7e658716a10e9fe941db05e929cb6)]
- ci(jenkins): build and push eea-website-backend-devel image from Jenkins

On master, right after eeacms/eea-website-backend:latest is pushed and while it is
still on the node, build develop/ and push eeacms/eea-website-backend-devel:latest. - [valentinab25 -  [`ac9ae22`](https://github.com/eea/eea-website-backend/commit/ac9ae22026d05a790d627344fa4599f530a477a9)]
- fix(develop): run devel build steps as root

The base image runs as the non-root plone user (500:500) since 9f02949,
so apt-get in develop/Dockerfile failed with 'Permission denied'.
Switch to root for the build and back to 500:500 at the end, as in
advisory-board-backend. - [valentinab25 -  [`5d394fb`](https://github.com/eea/eea-website-backend/commit/5d394fb4755d735fc7efb73ffc25f6b3eee66f9a)]

## [6.1.6-3](https://github.com/eea/eea-website-backend/releases/tag/6.1.6-3) - 2026-12-11T14:06:14Z

### Internal

- chore(docker): run container as non-root plone user by default (#15)

* chore(docker): run container as non-root plone user by default

* fix(docker): use numeric USER 500:500 for Kubernetes runAsNonRoot - [Alin Voinea -  [`9f02949`](https://github.com/eea/eea-website-backend/commit/9f029495ff965cb9fc7bf6031e030648a7225af6)]

## [6.1.6-2](https://github.com/eea/eea-website-backend/releases/tag/6.1.6-2) - 2026-11-12T00:32:04Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.6-1 ~ 6.1.6-2 

##### eeacms/plone-backend:[6.1.6-2](https://github.com/eea/plone-backend/releases/tag/6.1.6-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 14.2 ~ 14.3

* Change: Support composed image metadata and alt provenance in image blocks - refs #305021
 [razvanMiu]


## [6.1.6-1](https://github.com/eea/eea-website-backend/releases/tag/6.1.6-1) - 2026-11-10T20:11:31Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.5-1 ~ 6.1.6-1 

##### eeacms/plone-backend:[6.1.6-1](https://github.com/eea/plone-backend/releases/tag/6.1.6-1)
###### Plone

###### Upgrade 6.1.5 ~ 6.1.6 

* Plone [6.1.6](https://plone.org/download/releases/6.1.6)

###### Internal

- Upgrade Plone backend to 6.1.6

Base image plone/plone-backend:6.1.6, fixing the 20261110 remote code
execution advisory. Verified on the built image: Products.CMFPlone 6.1.6,
Products.CMFEditions 4.0.7, Products.MimetypesRegistry 3.0.2,
plone.batching 2.0.8, plone.restapi 9.15.8 -- the versions named in the
advisory -- plus AccessControl 7.3 -> 7.7 and RestrictedPython 8.3 -> 9.0,
whose guarded_sorted/guarded_tuple/guarded_bytes keep bytes/sorted/tuple/zip
available to restricted code.

No conflicts between constraints.txt and the 6.1.6 dist constraints.
Full container test suite: 11/11 passed on the built image.

Held back on purpose:
- collective.taxonomy==3.1.8dev1 (collective/collective.taxonomy#172 open) - [Alin Voinea - [`3134e39`](https://github.com/eea/plone-backend/commit/3134e39fd2f1e59a0f9b56c1f5484485cd619f50)]


## [6.1.5-3](https://github.com/eea/eea-website-backend/releases/tag/6.1.5-3) - 2026-11-02T00:20:12Z

### Internal

- feat: Run the development environment in Docker Sandboxes

sbx bind-mounts the workspace at its host path but runs a different OS, so the
venv created on the host cannot be used there, and `python -m venv` used to
overwrite it in place. Move the environment out of the checkout: `.venv` on the
host and `.venv-sbx` inside a sandbox (detected via SANDBOX_NAME/WORKSPACE_DIR,
which sbx exports), so both can coexist in the same bind-mounted directory.

`make sandbox` prepares a fresh sandbox: it installs the native build
dependencies Plone needs when a wheel is missing (libpq, libldap, libxml2,
libjpeg, ... - the plone/container-backend Dockerfile.builder list, mapped to
Ubuntu 26.04 names), installs Python 3.12 with uv (the sandbox ships 3.14, newer
than Plone 6.1 supports) and then runs `make all`. Outside a sandbox it is a
no-op.

Also download plone-constraints.txt atomically: a request blocked by the
sandbox network policy answered with an error body and clobbered the tracked
file. - [Alin Voinea -  [`096acfa`](https://github.com/eea/eea-website-backend/commit/096acfa014587c64564e9265818228abc769d354)]

## [6.1.5-2](https://github.com/eea/eea-website-backend/releases/tag/6.1.5-2) - 2026-10-30T12:49:45Z

### Internal

- chore: Improve make issues dev command - [Alin Voinea -  [`f04bd71`](https://github.com/eea/eea-website-backend/commit/f04bd71ba8b022f4b7f01e524dd03864ff3b56f6)]
- fix: Keep betterleaks allow comment on the password assignment

ruff format wrapped the credential read and moved the '# betterleaks:allow'
comment to the closing parenthesis, so secret-literal-assignment flagged the
self.password assignment line. Read the credentials in a dedicated method so
the assignment and its allow comment stay on one short line. - [Alin Voinea -  [`11cc541`](https://github.com/eea/eea-website-backend/commit/11cc5411bc4c52945f85cf1bcd4c4d71cca806e2)]
- chore: Upgrade dev environment to Plone 6.1.5

Bump PLONE_VERSION to 6.1.5 and refresh the tracked plone-constraints.txt
snapshot from dist.plone.org/release/6.1.5/constraints.txt.

Drop the explicit plone.app.upgrade==3.3.1 install: Plone 6.1.5 ships 3.3.2,
so the old pin would have downgraded it.

Bump the RelStorage dev pins: relstorage 4.3.0, psycopg2 2.9.13,
python-ldap 3.4.8 (pas.plugins.ldap 1.8.4 was already current). - [Alin Voinea -  [`0ec9048`](https://github.com/eea/eea-website-backend/commit/0ec90482ad26664f9f7426c32249f298c13fc1c3)]

## [6.1.5-1](https://github.com/eea/eea-website-backend/releases/tag/6.1.5-1) - 2026-10-30T11:42:46Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-24 ~ 6.1.5-1 

##### eeacms/plone-backend:[6.1.5-1](https://github.com/eea/plone-backend/releases/tag/6.1.5-1)
###### Plone

###### Upgrade 6.1.4 ~ 6.1.5 

* Plone [6.1.5](https://plone.org/download/releases/6.1.5)

###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.15 ~ 1.16

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.8.0 ~ 2.9.1

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.41.0 ~ 0.41.3

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 3.5.0 ~ 3.5.6

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.5.0 ~ 3.6.0

###### [pyasn1](https://pypi.org/project/pyasn1/#changelog): 0.6.3 ~ 0.6.5

###### [python-ldap](https://pypi.org/project/python-ldap/#changelog): 3.4.5 ~ 3.4.8

###### [requests-futures](https://pypi.org/project/requests-futures/#changelog): 1.0.2 ~ 1.1.0

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 2.58.0 ~ 2.73.0

###### Internal

- Upgrade Plone backend to 6.1.5 (#14)

* Upgrade Plone backend to 6.1.5

Base image plone/plone-backend:6.1.5 (last maintenance release of the 6.1 series).

Drop the explicit Products.isurlinportal==3.1.0 install: Plone 6.1.5 already
ships 3.1.0 (verified on the built image), so the security fix from the
20260302 advisory now comes from the base image.

* Upgrade picked pins

Patch/minor bumps within the same major:
python-ldap 3.4.5 -> 3.4.8, collective.exportimport 1.15 -> 1.16,
amqp 5.3.1 -> 5.4.1, dnspython 2.8.0 -> 2.9.1, eventlet 0.41.0 -> 0.41.3,
greenlet 3.5.0 -> 3.5.6, ijson 3.5.0 -> 3.6.0, pyasn1 0.6.3 -> 0.6.5,
requests-futures 1.0.2 -> 1.1.0, sentry-sdk 2.58.0 -> 2.73.0.

Held back on purpose:
- elasticsearch 8.x / elastic-transport 8.x (9.x requires an ES 9 server)
- yafowil stack 4.x (must be upgraded together with pas.plugins.*)
- collective.taxonomy==3.1.8dev1 (collective/collective.taxonomy#172 still open) - [Alin Voinea - [`d2f7142`](https://github.com/eea/plone-backend/commit/d2f71424773f0fc57d1e42a25df7c26e4a40536b)]


## [6.1.4-56](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-56) - 2026-10-30T00:34:10Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-23 ~ 6.1.4-24 

##### eeacms/plone-backend:[6.1.4-24](https://github.com/eea/plone-backend/releases/tag/6.1.4-24)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 14.1 ~ 14.2

* Feature: enrich serialized internal Image blocks with the permission-safe
 live Image title, lazily classify legacy alt provenance, and remove the
 transient title again during deserialization (issue #305021).
 [razvanMiu]

### Dependency updates

##### [eea.genai.core](https://github.com/eea/eea.genai.core/releases): 1.2 ~ 1.3

* Change: Multimodal enrichers, extensible settings sections, and SSR feature flags
  [razvanMiu]
* Feature: packages can contribute settings sections to both GenAI
  controlpanels through named ``IGenAISettingsSection`` utilities, without
  introducing package-specific dependencies into core.
* Feature: expose explicitly allowlisted feature flags through public
  ``GET @genai-settings`` for frontend SSR. Administrative configuration is
  not included in this response.
* Fix: cap ``fastmcp<4`` and ``mcp<2`` — pydantic-ai 1.107.0 is
  incompatible with the mcp SDK 2.x (``mcp.shared.context.RequestContext``
  was removed) and its unpinned ``fastmcp>=3.3.0`` requirement drifted to
  fastmcp 4.x -> mcp 2.x, breaking the ``pydantic_ai.mcp`` import on fresh
  installs (issue #305021)
* Feature: multimodal prompts — enrichers can now contribute non-text
  content parts (e.g. pydantic_ai ``ImageUrl``) to the agent's user
  prompt via ``Enricher.content_parts()`` (issue #305021)
* Feature: agents can opt in to AI-generated summary markers via the
  ``summary_markers`` config key (issue #305021)
* Feature: agents can cap summary length via the ``max_summary_length``
  config key — generation is retried once when the model overshoots
  (consumed by eea.genai.summary.generate) (issue #305021)
  [razvanMiu refs #305021]

##### [eea.genai.summary](https://github.com/eea/eea.genai.summary/releases): 1.0 ~ 2.1

* Feature: contribute Image AI settings to the shared GenAI controlpanel:
  disabled by default, shared title/alt maximum of 64 characters, and
  description maximum of 500 characters. Both global and Image switches
  must permit generation.
  [razvanMiu refs #305021]
* Feature: apply configured character limits to Image generation prompts
  and validated responses; retry oversized output once, then fail without
  truncation.
  [razvanMiu refs #305021]
* Upgrade: profile 1.0 to 2.0 installs the Image AI registry records only,
  preserving existing settings without purging records or importing dependencies.
  No core upgrade or legacy Image behavior cleanup is included.
  [razvanMiu refs #305021]
* Feature: add stateless ``@image-metadata`` and ``@image-alt`` services.
  The first analyses unpersisted upload bytes and returns validated title and
  description before ordinary Image creation; the second returns a validated,
  non-persisting alt suggestion for an existing Image.
  [razvanMiu refs #305021]
* Security: transient image analysis validates base64, media type, decoded
  size, dimensions, total pixels, MIME/content agreement, and Pillow
  decompression-bomb signals before model invocation. Invalid transient input
  fails closed and unverified original bytes are never sent to the provider.
  [razvanMiu refs #305021]
* Feature: dedicated structured-output ``image_metadata`` and ``image_alt``
  agents return plain marker-free values with bounded lengths and controlled
  output language.
  [razvanMiu refs #305021]
* Change: remove the undeployed Image creation subscriber, Image-specific
  ``llm_summary`` agent coupling, and ``llm_summary`` portal-catalog metadata
  column. Generic behavior-driven summaries remain unchanged for content that
  explicitly provides ``ILLMSummary``.
  [razvanMiu refs #305021]
* Fix: ``@llm-summary-batch`` commits each object individually, validates
  limit/offset, reports detailed status/counts, and isolates per-object
  failures.
  [razvanMiu refs #305021]
* Fix: ``@llm-summary`` and ``@llm-summary-batch`` requests are exempt from
  plone.protect CSRF checks in line with plone.restapi content services.
* Add a handler-only uninstall profile so the add-on can be uninstalled without
  a missing-profile warning.
  [razvanMiu refs #305021]


## [6.1.4-55](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-55) - 2026-10-13T23:36:06Z

### Dependency updates

##### [eea.api.versions](https://github.com/eea/eea.api.versions/releases): 1.4 ~ 1.5

* Change: fix: sort versions by effective date instead of creation date - refs #309424
  [ana-oprea]


## [6.1.4-54](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-54) - 2026-10-12T23:38:22Z

### Dependency updates

##### [eea.website.policy](https://github.com/eea/eea.website.policy/releases): 4.5 ~ 4.6

* Change: Remove epanet_our_group action and introduce children_sort_on fields
  [nileshgulia1]


## [6.1.4-53](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-53) - 2026-10-02T00:58:28Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-22 ~ 6.1.4-23 

##### eeacms/plone-backend:[6.1.4-23](https://github.com/eea/plone-backend/releases/tag/6.1.4-23)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 14.0 ~ 14.1

* Change: Add children sort_order and sort_on for given portal_types to sort
 [nileshgulia1]


## [6.1.4-52](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-52) - 2026-10-01T00:38:45Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-21 ~ 6.1.4-22 

##### eeacms/plone-backend:[6.1.4-22](https://github.com/eea/plone-backend/releases/tag/6.1.4-22)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.9 ~ 14.0

* Change: Revert to no subsite logo behavior, not needed 
 [tedw87]


## [6.1.4-51](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-51) - 2026-09-30T00:00:27Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-20 ~ 6.1.4-21 

##### eeacms/plone-backend:[6.1.4-21](https://github.com/eea/plone-backend/releases/tag/6.1.4-21)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.8 ~ 13.9

* Change: Release - Restore subsite expansion adapter for subsite_logo_main
 [tedw87]


## [6.1.4-50](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-50) - 2026-09-26T01:15:56Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-19 ~ 6.1.4-20 

##### eeacms/plone-backend:[6.1.4-20](https://github.com/eea/plone-backend/releases/tag/6.1.4-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.7 ~ 13.8

* Change: Add Subsite Behaviour, Expose main logo setting in Subsite REST response
 [tedw87]
* Feature: Add support for sort_on and sort_order through portal_actions
 [nileshgulia1]

### Dependency updates

##### [eea.website.policy](https://github.com/eea/eea.website.policy/releases): 4.4 ~ 4.5

* Change: Add context_navigation actions for Epanet Subsite
  [nileshgulia1]


## [6.1.4-49](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-49) - 2026-09-18T14:55:23Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-18 ~ 6.1.4-19 

##### eeacms/plone-backend:[6.1.4-19](https://github.com/eea/plone-backend/releases/tag/6.1.4-19)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.4 ~ 6.5

* Fix: Load Publication type values in listing block selection criteria.
 Include an upgrade step to enable vocabulary fetching on existing sites.
 [refs #305522]


## [6.1.4-48](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-48) - 2026-09-16T23:51:51Z

### Dependency updates

#### New packages

##### [eea.genai.blocks](https://github.com/eea/eea.genai.blocks): 1.0

##### [eea.genai.core](https://github.com/eea/eea.genai.core): 1.2

##### [eea.genai.summary](https://github.com/eea/eea.genai.summary): 1.0

### Internal

- add genai addons (#12)

* add genai addons

* Pin genai dependencies

---------

Co-authored-by: Alin Voinea <contact@avoinea.com> - [Miu Razvan -  [`f95d4a7`](https://github.com/eea/eea-website-backend/commit/f95d4a71710e14f1df7e4cdd76fb1afd927ba6be)]

## [6.1.4-47](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-47) - 2026-09-11T23:42:25Z

### Internal

- Update plone-contraints.txt - [Alin Voinea -  [`21770d4`](https://github.com/eea/eea-website-backend/commit/21770d4002b800d63a4b28d7c09f9bb3e3e3a1b7)]

## [6.1.4-46](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-46) - 2026-08-25T23:32:35Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-18 

##### eeacms/plone-backend:[6.1.4-18](https://github.com/eea/plone-backend/releases/tag/6.1.4-18)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.6 ~ 13.7

* Fix: Apply ``CACHE_TTL`` consistently to the RAM fallback as well as Redis
 and Memcached.
 [razvanMiu]
##### eeacms/plone-backend:[6.1.4-17](https://github.com/eea/plone-backend/releases/tag/6.1.4-17)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.4 ~ 13.6

* Change: Release Move @siblings endpoint from eea.restapi to eea.volto.policy (#123)
 [avoinea]

* Change: Own the global ``plone.memoize`` cache chooser and its Redis,
 Memcached, and RAM backends.
 [razvanMiu]

###### New packages

###### [redis](https://pypi.org/project/redis/#changelog): 8.1.0

###### Internal

- Add redis==8.1.0 - [Alin Voinea - [`b3f4401`](https://github.com/eea/plone-backend/commit/b3f4401bf365e811a648ceaadade2426eda60049)]
##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.9 ~ 13.0

* Fix: Invalidate memoized connector data when provider content changes; TTL
  continues to bound staleness of external data sources.
  [razvanMiu]
* Fix: normalize empty connector-data responses and validate virtual-page
  preload envelopes.
  [razvanMiu]
* Change: document connector payload as public SSR request identity metadata.
  [razvanMiu]
* Change: Move the global ``plone.memoize`` cache policy to
  ``eea.volto.policy``.
  [razvanMiu]

### Internal

- change: Script to migrate Folder to Document - refs #305576 - [Alin Voinea -  [`1d4ceaf`](https://github.com/eea/eea-website-backend/commit/1d4ceaf5db327ccb27592cce67af096a68f3fcd5)]
- Fix migration script readme - [Alin Voinea -  [`6bea3e9`](https://github.com/eea/eea-website-backend/commit/6bea3e9eaf1bd6903b7ffc05fabcc4e3a1863ca8)]
- Fix migration script - [Alin Voinea -  [`1b97d97`](https://github.com/eea/eea-website-backend/commit/1b97d973b37a5f116dfd9c900c56b9473d7ae814)]

## [6.1.4-45](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-45) - 2026-08-24T23:32:33Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-18 

##### eeacms/plone-backend:[6.1.4-18](https://github.com/eea/plone-backend/releases/tag/6.1.4-18)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.6 ~ 13.7

* Fix: Apply ``CACHE_TTL`` consistently to the RAM fallback as well as Redis
 and Memcached.
 [razvanMiu]
##### eeacms/plone-backend:[6.1.4-17](https://github.com/eea/plone-backend/releases/tag/6.1.4-17)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.4 ~ 13.6

* Change: Release Move @siblings endpoint from eea.restapi to eea.volto.policy (#123)
 [avoinea]

* Change: Own the global ``plone.memoize`` cache chooser and its Redis,
 Memcached, and RAM backends.
 [razvanMiu]

###### New packages

###### [redis](https://pypi.org/project/redis/#changelog): 8.1.0

###### Internal

- Add redis==8.1.0 - [Alin Voinea - [`b3f4401`](https://github.com/eea/plone-backend/commit/b3f4401bf365e811a648ceaadade2426eda60049)]
##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.9 ~ 13.0

* Fix: Invalidate memoized connector data when provider content changes; TTL
  continues to bound staleness of external data sources.
  [razvanMiu]
* Fix: normalize empty connector-data responses and validate virtual-page
  preload envelopes.
  [razvanMiu]
* Change: document connector payload as public SSR request identity metadata.
  [razvanMiu]
* Change: Move the global ``plone.memoize`` cache policy to
  ``eea.volto.policy``.
  [razvanMiu]

### Internal

- change: Script to migrate Folder to Document - refs #305576 - [Alin Voinea -  [`1d4ceaf`](https://github.com/eea/eea-website-backend/commit/1d4ceaf5db327ccb27592cce67af096a68f3fcd5)]
- Fix migration script readme - [Alin Voinea -  [`6bea3e9`](https://github.com/eea/eea-website-backend/commit/6bea3e9eaf1bd6903b7ffc05fabcc4e3a1863ca8)]
- Fix migration script - [Alin Voinea -  [`1b97d97`](https://github.com/eea/eea-website-backend/commit/1b97d973b37a5f116dfd9c900c56b9473d7ae814)]

## [6.1.4-44](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-44) - 2026-08-24T15:06:57Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-18 

##### eeacms/plone-backend:[6.1.4-18](https://github.com/eea/plone-backend/releases/tag/6.1.4-18)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.6 ~ 13.7

* Fix: Apply ``CACHE_TTL`` consistently to the RAM fallback as well as Redis
 and Memcached.
 [razvanMiu]
##### eeacms/plone-backend:[6.1.4-17](https://github.com/eea/plone-backend/releases/tag/6.1.4-17)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.4 ~ 13.6

* Change: Release Move @siblings endpoint from eea.restapi to eea.volto.policy (#123)
 [avoinea]

* Change: Own the global ``plone.memoize`` cache chooser and its Redis,
 Memcached, and RAM backends.
 [razvanMiu]

###### New packages

###### [redis](https://pypi.org/project/redis/#changelog): 8.1.0

###### Internal

- Add redis==8.1.0 - [Alin Voinea - [`b3f4401`](https://github.com/eea/plone-backend/commit/b3f4401bf365e811a648ceaadade2426eda60049)]
##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.9 ~ 13.0

* Fix: Invalidate memoized connector data when provider content changes; TTL
  continues to bound staleness of external data sources.
  [razvanMiu]
* Fix: normalize empty connector-data responses and validate virtual-page
  preload envelopes.
  [razvanMiu]
* Change: document connector payload as public SSR request identity metadata.
  [razvanMiu]
* Change: Move the global ``plone.memoize`` cache policy to
  ``eea.volto.policy``.
  [razvanMiu]

### Internal

- change: Script to migrate Folder to Document - refs #305576 - [Alin Voinea -  [`1d4ceaf`](https://github.com/eea/eea-website-backend/commit/1d4ceaf5db327ccb27592cce67af096a68f3fcd5)]
- Fix migration script readme - [Alin Voinea -  [`6bea3e9`](https://github.com/eea/eea-website-backend/commit/6bea3e9eaf1bd6903b7ffc05fabcc4e3a1863ca8)]
- Fix migration script - [Alin Voinea -  [`1b97d97`](https://github.com/eea/eea-website-backend/commit/1b97d973b37a5f116dfd9c900c56b9473d7ae814)]

## [6.1.4-43](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-43) - 2026-08-23T23:41:46Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-18 

##### eeacms/plone-backend:[6.1.4-18](https://github.com/eea/plone-backend/releases/tag/6.1.4-18)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.6 ~ 13.7

* Fix: Apply ``CACHE_TTL`` consistently to the RAM fallback as well as Redis
 and Memcached.
 [razvanMiu]
##### eeacms/plone-backend:[6.1.4-17](https://github.com/eea/plone-backend/releases/tag/6.1.4-17)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.4 ~ 13.6

* Change: Release Move @siblings endpoint from eea.restapi to eea.volto.policy (#123)
 [avoinea]

* Change: Own the global ``plone.memoize`` cache chooser and its Redis,
 Memcached, and RAM backends.
 [razvanMiu]

###### New packages

###### [redis](https://pypi.org/project/redis/#changelog): 8.1.0

###### Internal

- Add redis==8.1.0 - [Alin Voinea - [`b3f4401`](https://github.com/eea/plone-backend/commit/b3f4401bf365e811a648ceaadade2426eda60049)]
##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.9 ~ 13.0

* Fix: Invalidate memoized connector data when provider content changes; TTL
  continues to bound staleness of external data sources.
  [razvanMiu]
* Fix: normalize empty connector-data responses and validate virtual-page
  preload envelopes.
  [razvanMiu]
* Change: document connector payload as public SSR request identity metadata.
  [razvanMiu]
* Change: Move the global ``plone.memoize`` cache policy to
  ``eea.volto.policy``.
  [razvanMiu]

### Internal

- change: Script to migrate Folder to Document - refs #305576 - [Alin Voinea -  [`1d4ceaf`](https://github.com/eea/eea-website-backend/commit/1d4ceaf5db327ccb27592cce67af096a68f3fcd5)]
- Fix migration script readme - [Alin Voinea -  [`6bea3e9`](https://github.com/eea/eea-website-backend/commit/6bea3e9eaf1bd6903b7ffc05fabcc4e3a1863ca8)]
- Fix migration script - [Alin Voinea -  [`1b97d97`](https://github.com/eea/eea-website-backend/commit/1b97d973b37a5f116dfd9c900c56b9473d7ae814)]

## [6.1.4-42](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-42) - 2026-08-22T23:40:39Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-18 

##### eeacms/plone-backend:[6.1.4-18](https://github.com/eea/plone-backend/releases/tag/6.1.4-18)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.6 ~ 13.7

* Fix: Apply ``CACHE_TTL`` consistently to the RAM fallback as well as Redis
 and Memcached.
 [razvanMiu]
##### eeacms/plone-backend:[6.1.4-17](https://github.com/eea/plone-backend/releases/tag/6.1.4-17)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.4 ~ 13.6

* Change: Release Move @siblings endpoint from eea.restapi to eea.volto.policy (#123)
 [avoinea]

* Change: Own the global ``plone.memoize`` cache chooser and its Redis,
 Memcached, and RAM backends.
 [razvanMiu]

###### New packages

###### [redis](https://pypi.org/project/redis/#changelog): 8.1.0

###### Internal

- Add redis==8.1.0 - [Alin Voinea - [`b3f4401`](https://github.com/eea/plone-backend/commit/b3f4401bf365e811a648ceaadade2426eda60049)]
##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.9 ~ 13.0

* Fix: Invalidate memoized connector data when provider content changes; TTL
  continues to bound staleness of external data sources.
  [razvanMiu]
* Fix: normalize empty connector-data responses and validate virtual-page
  preload envelopes.
  [razvanMiu]
* Change: document connector payload as public SSR request identity metadata.
  [razvanMiu]
* Change: Move the global ``plone.memoize`` cache policy to
  ``eea.volto.policy``.
  [razvanMiu]

### Internal

- change: Script to migrate Folder to Document - refs #305576 - [Alin Voinea -  [`1d4ceaf`](https://github.com/eea/eea-website-backend/commit/1d4ceaf5db327ccb27592cce67af096a68f3fcd5)]
- Fix migration script readme - [Alin Voinea -  [`6bea3e9`](https://github.com/eea/eea-website-backend/commit/6bea3e9eaf1bd6903b7ffc05fabcc4e3a1863ca8)]
- Fix migration script - [Alin Voinea -  [`1b97d97`](https://github.com/eea/eea-website-backend/commit/1b97d973b37a5f116dfd9c900c56b9473d7ae814)]

## [6.1.4-41](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-41) - 2026-08-21T23:41:47Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-18 

##### eeacms/plone-backend:[6.1.4-18](https://github.com/eea/plone-backend/releases/tag/6.1.4-18)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.6 ~ 13.7

* Fix: Apply ``CACHE_TTL`` consistently to the RAM fallback as well as Redis
 and Memcached.
 [razvanMiu]
##### eeacms/plone-backend:[6.1.4-17](https://github.com/eea/plone-backend/releases/tag/6.1.4-17)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.4 ~ 13.6

* Change: Release Move @siblings endpoint from eea.restapi to eea.volto.policy (#123)
 [avoinea]

* Change: Own the global ``plone.memoize`` cache chooser and its Redis,
 Memcached, and RAM backends.
 [razvanMiu]

###### New packages

###### [redis](https://pypi.org/project/redis/#changelog): 8.1.0

###### Internal

- Add redis==8.1.0 - [Alin Voinea - [`b3f4401`](https://github.com/eea/plone-backend/commit/b3f4401bf365e811a648ceaadade2426eda60049)]
##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.9 ~ 13.0

* Fix: Invalidate memoized connector data when provider content changes; TTL
  continues to bound staleness of external data sources.
  [razvanMiu]
* Fix: normalize empty connector-data responses and validate virtual-page
  preload envelopes.
  [razvanMiu]
* Change: document connector payload as public SSR request identity metadata.
  [razvanMiu]
* Change: Move the global ``plone.memoize`` cache policy to
  ``eea.volto.policy``.
  [razvanMiu]

### Internal

- change: Script to migrate Folder to Document - refs #305576 - [Alin Voinea -  [`1d4ceaf`](https://github.com/eea/eea-website-backend/commit/1d4ceaf5db327ccb27592cce67af096a68f3fcd5)]
- Fix migration script readme - [Alin Voinea -  [`6bea3e9`](https://github.com/eea/eea-website-backend/commit/6bea3e9eaf1bd6903b7ffc05fabcc4e3a1863ca8)]
- Fix migration script - [Alin Voinea -  [`1b97d97`](https://github.com/eea/eea-website-backend/commit/1b97d973b37a5f116dfd9c900c56b9473d7ae814)]

## [6.1.4-40](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-40) - 2026-08-20T23:34:59Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-18 

##### eeacms/plone-backend:[6.1.4-18](https://github.com/eea/plone-backend/releases/tag/6.1.4-18)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.6 ~ 13.7

* Fix: Apply ``CACHE_TTL`` consistently to the RAM fallback as well as Redis
 and Memcached.
 [razvanMiu]
##### eeacms/plone-backend:[6.1.4-17](https://github.com/eea/plone-backend/releases/tag/6.1.4-17)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.4 ~ 13.6

* Change: Release Move @siblings endpoint from eea.restapi to eea.volto.policy (#123)
 [avoinea]

* Change: Own the global ``plone.memoize`` cache chooser and its Redis,
 Memcached, and RAM backends.
 [razvanMiu]

###### New packages

###### [redis](https://pypi.org/project/redis/#changelog): 8.1.0

###### Internal

- Add redis==8.1.0 - [Alin Voinea - [`b3f4401`](https://github.com/eea/plone-backend/commit/b3f4401bf365e811a648ceaadade2426eda60049)]
##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.9 ~ 13.0

* Fix: Invalidate memoized connector data when provider content changes; TTL
  continues to bound staleness of external data sources.
  [razvanMiu]
* Fix: normalize empty connector-data responses and validate virtual-page
  preload envelopes.
  [razvanMiu]
* Change: document connector payload as public SSR request identity metadata.
  [razvanMiu]
* Change: Move the global ``plone.memoize`` cache policy to
  ``eea.volto.policy``.
  [razvanMiu]

### Internal

- change: Script to migrate Folder to Document - refs #305576 - [Alin Voinea -  [`1d4ceaf`](https://github.com/eea/eea-website-backend/commit/1d4ceaf5db327ccb27592cce67af096a68f3fcd5)]
- Fix migration script readme - [Alin Voinea -  [`6bea3e9`](https://github.com/eea/eea-website-backend/commit/6bea3e9eaf1bd6903b7ffc05fabcc4e3a1863ca8)]
- Fix migration script - [Alin Voinea -  [`1b97d97`](https://github.com/eea/eea-website-backend/commit/1b97d973b37a5f116dfd9c900c56b9473d7ae814)]

## [6.1.4-39](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-39) - 2026-08-20T00:34:28Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-18 

##### eeacms/plone-backend:[6.1.4-18](https://github.com/eea/plone-backend/releases/tag/6.1.4-18)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.6 ~ 13.7

* Fix: Apply ``CACHE_TTL`` consistently to the RAM fallback as well as Redis
 and Memcached.
 [razvanMiu]
##### eeacms/plone-backend:[6.1.4-17](https://github.com/eea/plone-backend/releases/tag/6.1.4-17)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.4 ~ 13.6

* Change: Release Move @siblings endpoint from eea.restapi to eea.volto.policy (#123)
 [avoinea]

* Change: Own the global ``plone.memoize`` cache chooser and its Redis,
 Memcached, and RAM backends.
 [razvanMiu]

###### New packages

###### [redis](https://pypi.org/project/redis/#changelog): 8.1.0

###### Internal

- Add redis==8.1.0 - [Alin Voinea - [`b3f4401`](https://github.com/eea/plone-backend/commit/b3f4401bf365e811a648ceaadade2426eda60049)]
##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.9 ~ 13.0

* Fix: Invalidate memoized connector data when provider content changes; TTL
  continues to bound staleness of external data sources.
  [razvanMiu]
* Fix: normalize empty connector-data responses and validate virtual-page
  preload envelopes.
  [razvanMiu]
* Change: document connector payload as public SSR request identity metadata.
  [razvanMiu]
* Change: Move the global ``plone.memoize`` cache policy to
  ``eea.volto.policy``.
  [razvanMiu]


## [6.1.4-38](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-38) - 2026-08-19T00:48:27Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-17 

##### eeacms/plone-backend:[6.1.4-17](https://github.com/eea/plone-backend/releases/tag/6.1.4-17)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.4 ~ 13.6

* Change: Release Move @siblings endpoint from eea.restapi to eea.volto.policy (#123)
 [avoinea]

* Change: Own the global ``plone.memoize`` cache chooser and its Redis,
 Memcached, and RAM backends.
 [razvanMiu]

###### New packages

###### [redis](https://pypi.org/project/redis/#changelog): 8.1.0

###### Internal

- Add redis==8.1.0 - [Alin Voinea - [`b3f4401`](https://github.com/eea/plone-backend/commit/b3f4401bf365e811a648ceaadade2426eda60049)]
##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-37](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-37) - 2026-08-17T23:42:56Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-16 

##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-36](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-36) - 2026-08-16T23:39:28Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-16 

##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-35](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-35) - 2026-08-15T23:39:23Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-16 

##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-34](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-34) - 2026-08-14T23:38:49Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-16 

##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-33](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-33) - 2026-08-13T23:39:19Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-16 

##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-32](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-32) - 2026-08-12T23:42:20Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-16 

##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-31](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-31) - 2026-08-11T23:40:34Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-16 

##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-30](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-30) - 2026-08-10T23:50:03Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-16 

##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-29](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-29) - 2026-08-09T23:49:27Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-16 

##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-28](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-28) - 2026-08-08T23:46:01Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-16 

##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-27](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-27) - 2026-08-08T00:56:39Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-16 

##### eeacms/plone-backend:[6.1.4-16](https://github.com/eea/plone-backend/releases/tag/6.1.4-16)
###### Internal

- fix: arm64 image builds on github actions - [Alin Voinea - [`35cd2ff`](https://github.com/eea/plone-backend/commit/35cd2ff11bafcc6b19b5fb2425903f94acbee89b)]
##### eeacms/plone-backend:[6.1.4-15](https://github.com/eea/plone-backend/releases/tag/6.1.4-15)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.3 ~ 6.4

* Change: Release
 [dobri1408]
##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-25](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-25) - 2026-08-06T23:39:51Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-14 

##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-24](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-24) - 2026-08-06T01:01:26Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-14 

##### eeacms/plone-backend:[6.1.4-14](https://github.com/eea/plone-backend/releases/tag/6.1.4-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.3 ~ 13.4

* Fix: Override ``@@download`` view to return 404 instead of TypeError (500)
 when the content type has no primary file field.
 [avoinea - refs #306552]
##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-23](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-23) - 2026-08-04T23:52:38Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-13 

##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-22](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-22) - 2026-08-03T23:46:15Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-13 

##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-21](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-21) - 2026-08-02T23:46:57Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-13 

##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-20](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-20) - 2026-08-01T23:44:38Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-13 

##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-19](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-19) - 2026-07-31T23:54:28Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-13 

##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-18](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-18) - 2026-07-30T23:44:16Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-13 

##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-17](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-17) - 2026-07-29T23:44:17Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-12 ~ 6.1.4-13 

##### eeacms/plone-backend:[6.1.4-13](https://github.com/eea/plone-backend/releases/tag/6.1.4-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.2 ~ 6.3

* Change: Fix publication_type taxonomy vocabulary - refs #305522
 [avoinea]


## [6.1.4-16](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-16) - 2026-07-14T00:45:47Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-10 ~ 6.1.4-11 

##### eeacms/plone-backend:[6.1.4-11](https://github.com/eea/plone-backend/releases/tag/6.1.4-11)
###### Dependency updates

###### [eea.api.controlpanel](https://github.com/eea/eea.api.controlpanel/releases): 1.3 ~ 1.4

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.api.glossary](https://pypi.org/project/eea.api.glossary/#changelog): 1.6 ~ 1.7

###### [eea.api.layout](https://github.com/eea/eea.api.layout/releases): 3.4 ~ 3.5

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.banner](https://github.com/eea/eea.banner/releases): 1.7 ~ 1.8

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 6.0 ~ 6.1

* Feature: Add the Publication type taxonomy, search configuration,
 content-type behavior activation and CSV content migration report.
 [refs #305522]

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 4.0 ~ 4.1

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 8.4 ~ 8.5

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.schema.slate](https://github.com/eea/eea.schema.slate/releases): 1.3 ~ 1.4

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.sentry](https://github.com/eea/eea.sentry/releases): 3.1 ~ 3.2

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.2 ~ 13.3

* Change: fix: SonarQube report - refs #305404
 [avoinea]

###### [eea.zotero](https://github.com/eea/eea.zotero/releases): 1.5 ~ 1.6

* Change: fix: SonarQube report - refs #305404
 [avoinea]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.8 ~ 12.9

* Change: fix: SonarQube report - refs #305404
  [avoinea]

##### [eea.api.redirector](https://pypi.org/project/eea.api.redirector/#changelog): 0.3 ~ 0.4

##### [eea.api.versions](https://github.com/eea/eea.api.versions/releases): 1.3 ~ 1.4

* Change: fix: SonarQube report - refs #305404
  [avoinea]

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 16.1 ~ 16.2

* Change: fix: SonarQube report - refs #305404
  [avoinea]

##### [eea.dexterity.themes](https://github.com/eea/eea.dexterity.themes/releases): 1.5 ~ 1.6

* Change: fix: SonarQube report - refs #305404
  [avoinea]

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 2.4 ~ 2.5

* Change: fix: SonarQube report - refs #305404
  [avoinea]

##### [eea.progress.editing](https://github.com/eea/eea.progress.editing/releases): 3.1 ~ 3.2

* Change: fix: SonarQube report - refs #305404
  [avoinea]

##### [eea.progress.workflow](https://github.com/eea/eea.progress.workflow/releases): 3.2 ~ 3.3

* Change: fix: SonarQube report - refs #305404
  [avoinea]

##### [eea.stringinterp](https://github.com/eea/eea.stringinterp/releases): 1.2 ~ 1.3

* Change: fix: SonarQube report - refs #305404
  [avoinea]

##### [eea.website.policy](https://github.com/eea/eea.website.policy/releases): 4.2 ~ 4.4

* Change: Add betterleaks action
  [avoinea]

* Change: fix: SonarQube report - refs #305404
  [avoinea]

### Internal

- Add betterleaks action - [Dobricean Ioan Dorian -  [`a672d0a`](https://github.com/eea/eea-website-backend/commit/a672d0a78680fe668d7b9cd0d9b868e422e434db)]
- Add betterleaks action

Add betterleaks action - [Alin Voinea -  [`732b7ea`](https://github.com/eea/eea-website-backend/commit/732b7eaf8353c85f2f2fe44a3a1e00b10e031385)]

## [6.1.4-15](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-15) - 2026-07-11T00:34:24Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-9 ~ 6.1.4-10 

##### eeacms/plone-backend:[6.1.4-10](https://github.com/eea/plone-backend/releases/tag/6.1.4-10)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.1 ~ 13.2

* Fix: Delegate to collective.exportimport's image serializers when one of its
 export markers is present on the request.
 [claudiaifrim - refs #304938]


## [6.1.4-14](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-14) - 2026-07-07T13:38:59Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-8 ~ 6.1.4-9 

##### eeacms/plone-backend:[6.1.4-9](https://github.com/eea/plone-backend/releases/tag/6.1.4-9)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 13.0 ~ 13.1

* Fix: Normalize internal backend URLs (e.g. backend:8080) saved in volto blocks
 by SSR to avoid broken links. Add unit tests for URL normalizer.
 [razvanMiu - refs #305419]


## [6.1.4-13](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-13) - 2026-07-05T23:42:19Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-7 ~ 6.1.4-8 

##### eeacms/plone-backend:[6.1.4-8](https://github.com/eea/plone-backend/releases/tag/6.1.4-8)
###### Internal

- use postgres 14 - [valentinab25 - [`a94bc84`](https://github.com/eea/plone-backend/commit/a94bc84848c3928f235c3667030b8041a20a06be)]


## [6.1.4-12](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-12) - 2026-06-30T18:17:00Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 16.0 ~ 16.1

* Fix: Publish contained content rule now bypasses user permissions,
  so contained items (e.g. chart_static, map_static, visualization) are
  properly published when the parent Indicator is published by a
  WebReviewer or HoG user lacking "Review portal content" permission.
  [avoinea - refs #303236]


## [6.1.4-11](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-11) - 2026-06-25T23:33:10Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-6 ~ 6.1.4-7 

##### eeacms/plone-backend:[6.1.4-7](https://github.com/eea/plone-backend/releases/tag/6.1.4-7)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 5.5 ~ 6.0

* Feature: Add IGeoCoverageField marker interface on geo_coverage field
 for scoped serializer adapter registration in eea.volto.policy
 [avoinea - refs #296992]

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 3.0 ~ 4.0

* Feature: Add grouped geographic coverage helper methos
 [tedw87 - refs #296992]
* Change: Drop Python 2.7 and Plone 4 support.
 [avoinea - refs #296992]
* Fix: Replace lossy latin-1 encoding with explicit PATH_SEPARATOR stripping
 in taxonomy value normalization
 [avoinea - refs #296992]
* Feature: Add RAM caching (plone.memoize) to geotags, biotags and country
 mappings taxonomy parsing
 [avoinea - refs #296992]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 12.7 ~ 13.0

* Feature: Scope geo_coverage serializer to IGeoCoverageField marker interface
 instead of all JSON fields. Add eea.geolocation as explicit dependency.
 [avoinea - refs #296992]
* Feature: Serialize grouped geographic coverage
 [tedw87 - refs #296992]

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 15.6 ~ 16.0

* Feature: Add IGeoCoverageField marker interface on geo_coverage field
  for grouped geolocation serializer support
  [avoinea - refs #296992]


## [6.1.4-10](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-10) - 2026-06-18T17:27:00Z

### Internal

- test: increase retry times on failing test - [valentinab25 -  [`a90d1b2`](https://github.com/eea/eea-website-backend/commit/a90d1b2c0e8271ba895beff34a3ebfe94a164f86)]

## [6.1.4-9](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-9) - 2026-06-18T08:31:09Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-5 ~ 6.1.4-6 

##### eeacms/plone-backend:[6.1.4-6](https://github.com/eea/plone-backend/releases/tag/6.1.4-6)
###### Dependency updates

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 2.8 ~ 3.0

* New: Add EEA40 member states group (EEA38 + Ukraine + Moldova) to
 geotags taxonomy. Includes upgrade step for existing sites and
 updated VDEX profile for new installations.
 [avoinea - refs #304772]


## [6.1.4-8](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-8) - 2026-06-11T23:34:44Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.7 ~ 12.8

* Fix: return 404 from ``@connector-data`` for content without a connector
  data provider instead of raising ``ValueError``
  [dobri1408]


## [6.1.4-7](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-7) - 2026-06-04T09:25:50Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-4 ~ 6.1.4-5 

##### eeacms/plone-backend:[6.1.4-5](https://github.com/eea/plone-backend/releases/tag/6.1.4-5)
###### Internal

- Add zodbpack configuration for RelStorage - [dobri1408 - [`16651a2`](https://github.com/eea/plone-backend/commit/16651a2e6890173e965330b89f4540232c9febed)]
- Add zodbpack.conf to Dockerfile - [dobri1408 - [`1cdbfc6`](https://github.com/eea/plone-backend/commit/1cdbfc61b64b485227f3e2bb290b7c5d065da760)]


## [6.1.4-6](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-6) - 2026-05-27T00:39:23Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-3 ~ 6.1.4-4 

##### eeacms/plone-backend:[6.1.4-4](https://github.com/eea/plone-backend/releases/tag/6.1.4-4)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 12.6 ~ 12.7

* Fix: Override Plone search RSS template to use feed item title property
 [dobri1408]

### Dependency updates

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 2.3 ~ 2.4

* Change: Implement eea.genai.summary customization
  [razvanMiu]


## [6.1.4-5](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-5) - 2026-05-22T00:06:57Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-2 ~ 6.1.4-3 

##### eeacms/plone-backend:[6.1.4-3](https://github.com/eea/plone-backend/releases/tag/6.1.4-3)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 12.4 ~ 12.6

* Fix: Restore Plone 5.2 / Plone 6 compatibility for Scripts/Styles viewlets
 (try scripts/styles modules, fall back to resource)
 [valipod]

* Fix: Point Scripts/Styles viewlets to their split modules (.scripts/.styles)
 [valipod]

###### Internal

- undo Release eea.volto.policy 12.5 - [valentinab25 - [`64cbda6`](https://github.com/eea/plone-backend/commit/64cbda678c004c2ed6a14b29fab9dc69b075d59f)]

### Dependency updates

##### [eea.progress.workflow](https://github.com/eea/eea.progress.workflow/releases): 3.1 ~ 3.2

* Change: Add integration tests for @workflow.progress REST API views
  [avoinea]


## [6.1.4-4](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-4) - 2026-05-08T23:18:54Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.6 ~ 12.7

* Fix: list index out of range
  [avoinea - sentry #420262]


## [6.1.4-3](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-3) - 2026-04-29T15:23:21Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.4-1 ~ 6.1.4-2 

##### eeacms/plone-backend:[6.1.4-2](https://github.com/eea/plone-backend/releases/tag/6.1.4-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 12.3 ~ 12.4

* Change: Cleanup printf - TeaserBlockSerializerBase._process_data called
 [avoinea]

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 15.5 ~ 15.6

* Change: fix: Archive content rule bypass security - refs #299417
  [avoinea]


## [6.1.4-2](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-2) - 2026-04-29T09:38:51Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 15.4 ~ 15.5

* Change: Fix arching not working bypass security 
  [dobri1408]


## [6.1.4-1](https://github.com/eea/eea-website-backend/releases/tag/6.1.4-1) - 2026-04-29T08:52:09Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-21 ~ 6.1.4-1 

##### eeacms/plone-backend:[6.1.4-1](https://github.com/eea/plone-backend/releases/tag/6.1.4-1)
###### Plone

###### Upgrade 6.1.3 ~ 6.1.4 

* Plone [6.1.4](https://plone.org/download/releases/6.1.4)

###### Dependency updates

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.40.3 ~ 0.41.0

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 3.2.4 ~ 3.5.0

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.4.0.post0 ~ 3.5.0

###### [odict](https://pypi.org/project/odict/#changelog): 1.9.0 ~ 2.0.0

###### [plumber](https://pypi.org/project/plumber/#changelog): 1.7 ~ 2.0.0

###### New packages

###### [authomatic](https://pypi.org/project/authomatic/#changelog): 1.3.0

###### [bda-cache](https://pypi.org/project/bda-cache/#changelog): 1.3.0

###### [hurry-filesize](https://pypi.org/project/hurry-filesize/#changelog): 0.9

###### [node-ext-ldap](https://pypi.org/project/node-ext-ldap/#changelog): 2.0.0

###### [node-ext-ugm](https://pypi.org/project/node-ext-ugm/#changelog): 2.0.0

###### [pyasn1](https://pypi.org/project/pyasn1/#changelog): 0.6.3

###### [pyyaml](https://pypi.org/project/pyyaml/#changelog): 6.0.3

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 2.58.0

###### [yafowil-bootstrap](https://pypi.org/project/yafowil-bootstrap/#changelog): 2.0.0a2

###### [yafowil-plone](https://pypi.org/project/yafowil-plone/#changelog): 5.0.0

###### [yafowil-widget-array](https://pypi.org/project/yafowil-widget-array/#changelog): 1.8

###### [yafowil-widget-dict](https://pypi.org/project/yafowil-widget-dict/#changelog): 1.9

###### [yafowil-yaml](https://pypi.org/project/yafowil-yaml/#changelog): 2.1

###### [z3c-jbot](https://pypi.org/project/z3c-jbot/#changelog): 3.1

###### Removed packages

###### [Authomatic](https://pypi.org/project/Authomatic/#changelog): 1.3.0

###### [bda.cache](https://pypi.org/project/bda.cache/#changelog): 1.3.0

###### [five.globalrequest](https://pypi.org/project/five.globalrequest/#changelog): 99.1

###### [hurry.filesize](https://pypi.org/project/hurry.filesize/#changelog): 0.9

###### [node.ext.ldap](https://pypi.org/project/node.ext.ldap/#changelog): 1.2

###### [node.ext.ugm](https://pypi.org/project/node.ext.ugm/#changelog): 1.1

###### [plone.synchronize](https://pypi.org/project/plone.synchronize/#changelog): 1.0.4

###### [sentry.sdk](https://pypi.org/project/sentry.sdk/#changelog): 2.45.0

###### [yafowil.bootstrap](https://pypi.org/project/yafowil.bootstrap/#changelog): 2.0.0a2

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 5.0.0

###### [yafowil.widget.array](https://pypi.org/project/yafowil.widget.array/#changelog): 1.7

###### [yafowil.widget.dict](https://pypi.org/project/yafowil.widget.dict/#changelog): 1.8

###### [yafowil.yaml](https://pypi.org/project/yafowil.yaml/#changelog): 2.0

###### Internal

- Upgrade Plone backend to 6.1.4 (#13)

* Upgrade Plone backend to 6.1.4

* fix resolutionimpossible

* Upgrade picked pins

---------

Co-authored-by: Alin Voinea <contact@avoinea.com> - [Teodor Voicu - [`b931d07`](https://github.com/eea/plone-backend/commit/b931d07f32827423ddcd971d45579b8f931ccd77)]
- fix: tests - [Alin Voinea - [`29aa349`](https://github.com/eea/plone-backend/commit/29aa3491676062d1733d692dcd4c189aff5d37c0)]
- CHANGELOG.md - [valentinab25 - [`c956dcd`](https://github.com/eea/plone-backend/commit/c956dcdc2b2c4e16b7533164bca11c74cfa848f8)]
- chore: Fix calculate version, remove wrong docs - [valentinab25 - [`20d7419`](https://github.com/eea/plone-backend/commit/20d74190e6c9475c2529be39b1371e7b857d8979)]


## [6.1.3-34](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-34) - 2026-04-28T09:57:41Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 15.3 ~ 15.4

* Fix: Fix Folder Icon not showing in indicators - refs #299417
  [dobri1408 - refs #299417]


## [6.1.3-31](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-31) - 2026-04-22T00:12:00Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-20 ~ 6.1.3-21 

##### eeacms/plone-backend:[6.1.3-21](https://github.com/eea/plone-backend/releases/tag/6.1.3-21)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 12.2 ~ 12.3

* Change: Rename header settings control panel and add @layout-blocks-duplicates endpoint
 [razvanMiu]

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 15.2 ~ 15.3

* Fix: disableNewBlocks on level 1 sections aggregated level and dissagregate level
  [avoinea - refs #302095]


## [6.1.3-30](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-30) - 2026-04-18T00:19:06Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-19 ~ 6.1.3-20 

##### eeacms/plone-backend:[6.1.3-20](https://github.com/eea/plone-backend/releases/tag/6.1.3-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 12.1 ~ 12.2

* Change: update default registry
 [razvanMiu]


## [6.1.3-29](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-29) - 2026-04-17T00:17:07Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-18 ~ 6.1.3-19 

##### eeacms/plone-backend:[6.1.3-19](https://github.com/eea/plone-backend/releases/tag/6.1.3-19)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 12.0 ~ 12.1

* Change: Change header defaults
 [razvanMiu]


## [6.1.3-28](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-28) - 2026-04-16T00:20:38Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-17 ~ 6.1.3-18 

##### eeacms/plone-backend:[6.1.3-18](https://github.com/eea/plone-backend/releases/tag/6.1.3-18)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 5.4 ~ 5.5

* Change: Add unit tests for seq_strip and tuplize functions
 [avoinea]


## [6.1.3-27](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-27) - 2026-04-15T00:20:56Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-16 ~ 6.1.3-17 

##### eeacms/plone-backend:[6.1.3-17](https://github.com/eea/plone-backend/releases/tag/6.1.3-17)
###### Dependency updates

###### [eea.api.layout](https://github.com/eea/eea.api.layout/releases): 3.3 ~ 3.4

* Change: Add unit tests for serializer blocks logic
 [avoinea]

###### [eea.banner](https://github.com/eea/eea.banner/releases): 1.5 ~ 1.7

* Change: Add unit tests for isTrue function
 [avoinea]

* Change: Add unit tests for isTrue function
 [avoinea]

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 2.7 ~ 2.8

* Change: feat: Add integration tests for @geolocation REST API views
 [avoinea]

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 8.3 ~ 8.4

* Change: Add integration tests for captchakey and CaptchaVerify
 [avoinea]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 11.4 ~ 12.0

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.5 ~ 12.6

* Change: Add unit tests for queryparser and queryfilter modules
  [avoinea]

##### [eea.api.redirector](https://pypi.org/project/eea.api.redirector/#changelog): 0.2 ~ 0.3

##### [eea.api.versions](https://github.com/eea/eea.api.versions/releases): 1.2 ~ 1.3

* Change: Add integration tests for eea.versions REST API endpoint
  [avoinea]

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 15.1 ~ 15.2

* Change: Add unit tests for remove_api_string, dedupe_data, and _unicode_save_string_concat
  [avoinea]

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 2.2 ~ 2.3

* Change: Add unit tests for utils, io_csv, and io_json modules
  [avoinea]

##### [eea.progress.editing](https://github.com/eea/eea.progress.editing/releases): 3.0 ~ 3.1

* Change: Add integration tests for @editing.progress REST API views
  [avoinea]


## [6.1.3-26](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-26) - 2026-03-26T01:25:31Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-15 ~ 6.1.3-16 

##### eeacms/plone-backend:[6.1.3-16](https://github.com/eea/plone-backend/releases/tag/6.1.3-16)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 11.3 ~ 11.4

* Change: (FIX): Fix 404 page when parent is private refs #284281
 [dobri1408]


## [6.1.3-25](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-25) - 2026-03-07T01:10:17Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-14 ~ 6.1.3-15 

##### eeacms/plone-backend:[6.1.3-15](https://github.com/eea/plone-backend/releases/tag/6.1.3-15)
###### Dependency updates

###### [collective.taxonomy](https://pypi.org/project/collective.taxonomy/#changelog): 3.1.7 ~ 3.1.8dev1

###### Internal

- Patch release collective.taxonomy 3.1.8dev1 - refs #285635 - [Alin Voinea - [`4b2a920`](https://github.com/eea/plone-backend/commit/4b2a9206481b84bf70fed0b9c830ce63ad35b78d)]

### Internal

- chore: Are collective.taxonomy to dev environment - [Alin Voinea -  [`380aa66`](https://github.com/eea/eea-website-backend/commit/380aa661bef139970fea972915ee3c48a8d534ca)]

## [6.1.3-24](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-24) - 2026-03-05T01:19:50Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-13 ~ 6.1.3-14 

##### eeacms/plone-backend:[6.1.3-14](https://github.com/eea/plone-backend/releases/tag/6.1.3-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 11.2 ~ 11.3

* Fix: Override titles on cards when target is selected
 [tedw87 - refs #298262]


## [6.1.3-23](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-23) - 2026-02-25T01:05:22Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-12 ~ 6.1.3-13 

##### eeacms/plone-backend:[6.1.3-13](https://github.com/eea/plone-backend/releases/tag/6.1.3-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 5.3 ~ 5.4

* Bug fix: Lang support for taxonomies
 [dobri1408 - refs #282886]


## [6.1.3-22](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-22) - 2026-02-11T00:21:11Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 15.0 ~ 15.1

* Feature: Add maxCharsOverflowPercent to Indicator's fixed layout
  [dobri1408 - refs #294806]

##### [eea.progress.editing](https://github.com/eea/eea.progress.editing/releases): 2.1 ~ 3.0

* Feature: Add support to enforce character limits in Section (Group) blocks
  [dobri1408 - refs #294806]


## [6.1.3-21](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-21) - 2026-02-06T01:01:44Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-11 ~ 6.1.3-12 

##### eeacms/plone-backend:[6.1.3-12](https://github.com/eea/plone-backend/releases/tag/6.1.3-12)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.5 ~ 1.7


## [6.1.3-20](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-20) - 2026-01-28T13:47:41Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-10 ~ 6.1.3-11 

##### eeacms/plone-backend:[6.1.3-11](https://github.com/eea/plone-backend/releases/tag/6.1.3-11)
###### Dependency updates

###### Downgrades 

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.6 ~ 1.5

###### Internal

- Revert pas.plugins.eea to previous version - [Teodor - [`c6f89e2`](https://github.com/eea/plone-backend/commit/c6f89e2c0e0e8e71cf5250791c38f84f3cf54a6a)]


## [6.1.3-19](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-19) - 2026-01-28T00:20:05Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.4 ~ 12.5

* Change: Release
  [laszlocseh]


## [6.1.3-18](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-18) - 2026-01-21T12:48:39Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 14.1 ~ 15.0

* Refactor: Rename workflow transition from 'archived' to 'archive' to follow
  Plone naming conventions (verb form for transitions, past tense for states)
  [avoinea - refs #289335]


## [6.1.3-17](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-17) - 2026-01-20T18:59:35Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 14.0 ~ 14.1

* Bug fix: Fix version linking sort order - drafts are newest (work in progress),
  not oldest. Correct order: archived < published < drafts
  [avoinea - refs #289335]


## [6.1.3-16](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-16) - 2026-01-20T14:26:26Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 12.4 ~ 14.0

* Feature: Upgrade step to link indicator versions by populating
  copied_from and copied_to fields based on naming conventions
  [avoinea - refs #289335]

* Feature: Add archived state to indicators
  [dobri1408 - refs #289335]


## [6.1.3-15](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-15) - 2025-12-24T00:19:59Z

### Internal

- chore: Add import_to_redis script - [Alin Voinea -  [`7576d96`](https://github.com/eea/eea-website-backend/commit/7576d9616e65c231ba38efa86ae6bc45c2f1500f)]

## [6.1.3-14](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-14) - 2025-12-23T00:54:33Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-9 ~ 6.1.3-10 

##### eeacms/plone-backend:[6.1.3-10](https://github.com/eea/plone-backend/releases/tag/6.1.3-10)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 11.1 ~ 11.2

* Fix: Index image scales with relative_path to context
 [avoinea - refs #295495]


## [6.1.3-13](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-13) - 2025-12-22T10:15:29Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-7 ~ 6.1.3-9 

##### eeacms/plone-backend:[6.1.3-9](https://github.com/eea/plone-backend/releases/tag/6.1.3-9)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 11.0 ~ 11.1

* Fix: Handle NoInteraction during inherited field lookup in indexing
 [avoinea - refs #295495]
##### eeacms/plone-backend:[6.1.3-8](https://github.com/eea/plone-backend/releases/tag/6.1.3-8)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 10.0 ~ 11.0

* Feature: Inheritable fields, for example inherit preview_image from parent if context doesn't have a preview_image
 [razvanMiu - refs #295495]


## [6.1.3-12](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-12) - 2025-12-20T00:18:19Z

### Dependency updates

##### [eea.api.redirector](https://pypi.org/project/eea.api.redirector/#changelog): 0.1 ~ 0.2


## [6.1.3-11](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-11) - 2025-12-13T00:18:17Z

### Dependency updates

##### [eea.dexterity.themes](https://github.com/eea/eea.dexterity.themes/releases): 1.4 ~ 1.5

* Change: Replace Python linting to ruff
  [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
  [mihaidobrescu1111 = refs #293593]


## [6.1.3-10](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-10) - 2025-12-04T18:50:11Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-6 ~ 6.1.3-7 

##### eeacms/plone-backend:[6.1.3-7](https://github.com/eea/plone-backend/releases/tag/6.1.3-7)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 9.3 ~ 10.0

###### What's Changed
* Advanced restricted block by @tedw87 in https://github.com/eea/eea.volto.policy/pull/88
* Release 10.0 by @avoinea in https://github.com/eea/eea.volto.policy/pull/89


**Full Changelog**: https://github.com/eea/eea.volto.policy/compare/9.3...10.0

###### Internal

- Release eea.volto.policy 10.0 - [Alin Voinea - [`505df34`](https://github.com/eea/plone-backend/commit/505df34459a3c50cf98ad63cdc4a6abe6f6c9c70)]

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 12.3 ~ 12.4

###### What's Changed
* Make dedupe_data to handle data sources without link by @dobri1408 in https://github.com/eea/eea.dexterity.indicators/pull/61
* Release by @avoinea in https://github.com/eea/eea.dexterity.indicators/pull/62
* Ruff by @mihaidobrescu1111 in https://github.com/eea/eea.dexterity.indicators/pull/63
* Release by @avoinea in https://github.com/eea/eea.dexterity.indicators/pull/64
* feat(contentRules): Add cr to publish Indicator contents, ref #294770 by @razvanMiu in https://github.com/eea/eea.dexterity.indicators/pull/65

###### New Contributors
* @mihaidobrescu1111 made their first contribution in https://github.com/eea/eea.dexterity.indicators/pull/63
* @razvanMiu made their first contribution in https://github.com/eea/eea.dexterity.indicators/pull/65

**Full Changelog**: https://github.com/eea/eea.dexterity.indicators/compare/12.1...12.4

##### [eea.website.policy](https://github.com/eea/eea.website.policy/releases): 4.1 ~ 4.2

###### What's Changed
* Fix jenkinsfile to use token by @valentinab25 in https://github.com/eea/eea.website.policy/pull/15

###### New Contributors
* @valentinab25 made their first contribution in https://github.com/eea/eea.website.policy/pull/15

**Full Changelog**: https://github.com/eea/eea.website.policy/compare/4.1...4.2

### Internal

- Release eea.website.policy 4.2, eea.dexterity.indicators 12.4 - [Alin Voinea -  [`99f6aab`](https://github.com/eea/eea-website-backend/commit/99f6aab3aa9d42b7e01e7ed6cc52234b02f42474)]

## [6.1.3-9](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-9) - 2025-12-02T08:49:02Z

### Dependency updates

#### New packages

##### [eea.api.redirector](https://pypi.org/project/eea.api.redirector/#changelog): 0.1

### Internal

- Add eea.api.redirector - [Alin Voinea -  [`40dddce`](https://github.com/eea/eea-website-backend/commit/40dddce1fef038b2b652932a5e35fce03378f52a)]

## [6.1.3-8](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-8) - 2025-11-29T00:18:37Z

### Internal

- chore: Add script to dev environment to cleanup CMFEditions versions - [Alin Voinea -  [`04af5a3`](https://github.com/eea/eea-website-backend/commit/04af5a38d3f0576d63a683119e3c42d1d01a7cb6)]

## [6.1.3-7](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-7) - 2025-11-22T00:18:40Z

### Dependency updates

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 2.1 ~ 2.2

* Change: better handle of backward compatibility, ref #293767
  [razvanMiu]

### Internal

- chore: Fix local dev plone.app.upgrade version - [Alin Voinea -  [`a57ee8b`](https://github.com/eea/eea-website-backend/commit/a57ee8bd835f92274f358d0c52f8e92c6a5d6a02)]
- Add eea.redis.redirector to dev environment - [Alin Voinea -  [`0fc5218`](https://github.com/eea/eea-website-backend/commit/0fc52187a7a744848aade18d593368a66fada93c)]
- chore: Add redis to dev environment - [Alin Voinea -  [`f1ed2d1`](https://github.com/eea/eea-website-backend/commit/f1ed2d1b068d92ed7df524c690bca0da7ac07e70)]
- chore: Rename redis redirector to eea.api.redirector - [Alin Voinea -  [`c798481`](https://github.com/eea/eea-website-backend/commit/c7984819c1d1d9b202617b85224ca4629b5253ae)]

## [6.1.3-6](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-6) - 2025-11-19T16:16:40Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-5 ~ 6.1.3-6 

##### eeacms/plone-backend:[6.1.3-6](https://github.com/eea/plone-backend/releases/tag/6.1.3-6)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 9.2 ~ 9.3

* Fix: migration script to handle missing catalog entries for images
 [ichim-david refs #254622]

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.5 ~ 1.6

###### Internal

- test: updated tests for 6.1.3 - refs #288125 - [Calin Vlad - [`e9884de`](https://github.com/eea/plone-backend/commit/e9884dec97f6ec1175052ca460927b0d01bff824)]

### Dependency updates

##### [eea.progress.workflow](https://github.com/eea/eea.progress.workflow/releases): 3.0 ~ 3.1

* Change: Replace Python linting to ruff
  [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
  [mihaidobrescu1111 = refs #293593]

##### [eea.website.policy](https://github.com/eea/eea.website.policy/releases): 4.0 ~ 4.1

* Change: Replace Python linting to ruff
  [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
  [mihaidobrescu1111 = refs #293593]

### Internal

- chore: Cleanup dev environment - [Alin Voinea -  [`73edf1d`](https://github.com/eea/eea-website-backend/commit/73edf1d331688cb5336c97768ef05a225e35a772)]
- chore: Fix curl plone-contraints.txt in dev environment - [Alin Voinea -  [`6d4720a`](https://github.com/eea/eea-website-backend/commit/6d4720a935c03640fce162647c99a09f8f366dcf)]
- chore: Fix dev environment python packages versions - [Alin Voinea -  [`f07aaa5`](https://github.com/eea/eea-website-backend/commit/f07aaa53b4158a41a198ed49c99fac07a4742d00)]
- test: update tests for 6.1.3 - refs #288125 - [Calin Vlad -  [`539216f`](https://github.com/eea/eea-website-backend/commit/539216f8bd44b972eefebdfb94895a2f02a72bb9)]

## [6.1.3-5](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-5) - 2025-11-18T18:08:49Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-4 ~ 6.1.3-5 

##### eeacms/plone-backend:[6.1.3-5](https://github.com/eea/plone-backend/releases/tag/6.1.3-5)
###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.12 ~ 1.15

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 2.0.0rc3 ~ 2.0.0

###### [pas.plugins.ldap](https://pypi.org/project/pas.plugins.ldap/#changelog): 1.8.3 ~ 1.8.4

###### [python-ldap](https://pypi.org/project/python-ldap/#changelog): 3.4.4 ~ 3.4.5

###### [sentry.sdk](https://pypi.org/project/sentry.sdk/#changelog): 2.42.1 ~ 2.45.0

###### Downgrades 

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.4.0 ~ 3.4.0.post0

###### Removed packages

###### [PyYAML](https://pypi.org/project/PyYAML/#changelog): 6.0.2

###### [z3c.jbot](https://pypi.org/project/z3c.jbot/#changelog): 3.1

###### Internal

- Upgrade packages pins to the latest minor release - [Alin Voinea - [`515577d`](https://github.com/eea/plone-backend/commit/515577d355a2250e58d8f7765a9155106aad6c8b)]
- fix: Remove duplicate package pins - [Alin Voinea - [`24ea3ac`](https://github.com/eea/plone-backend/commit/24ea3acd606241cbc509278248ff2304f911adf0)]


## [6.1.3-4](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-4) - 2025-11-18T16:40:48Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-3 ~ 6.1.3-4 

##### eeacms/plone-backend:[6.1.3-4](https://github.com/eea/plone-backend/releases/tag/6.1.3-4)
###### Dependency updates

###### [eea.api.controlpanel](https://github.com/eea/eea.api.controlpanel/releases): 1.2 ~ 1.3

* Change: Release
 [avoinea]

###### [eea.api.glossary](https://pypi.org/project/eea.api.glossary/#changelog): 1.5 ~ 1.6

###### [eea.api.layout](https://github.com/eea/eea.api.layout/releases): 3.2 ~ 3.3

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### [eea.banner](https://github.com/eea/eea.banner/releases): 1.4 ~ 1.5

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 2.6 ~ 2.7

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 8.2 ~ 8.3

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### [eea.schema.slate](https://github.com/eea/eea.schema.slate/releases): 1.2 ~ 1.3

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### [eea.sentry](https://github.com/eea/eea.sentry/releases): 3.0 ~ 3.1

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 9.1 ~ 9.2

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### [eea.zotero](https://github.com/eea/eea.zotero/releases): 1.4 ~ 1.5

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

###### Internal

- fix: Plone upgrades steps from 6.0.15 to 6.1.3 - refs #288125 - [Alin Voinea - [`33ab97d`](https://github.com/eea/plone-backend/commit/33ab97d0ea7aa73347273e1f512e488efb27db37)]

### Dependency updates

##### [eea.api.versions](https://github.com/eea/eea.api.versions/releases): 1.1 ~ 1.2

* Change: Replace Python linting to ruff
  [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
  [mihaidobrescu1111 = refs #293593]

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 12.2 ~ 12.3

* Change: Replace Python linting to ruff
  [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
  [mihaidobrescu1111 = refs #293593]

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 2.0 ~ 2.1

* Change: Replace Python linting to ruff
  [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
  [mihaidobrescu1111 = refs #293593]

##### [eea.progress.editing](https://github.com/eea/eea.progress.editing/releases): 2.0 ~ 2.1

* Change: Replace Python linting to ruff
  [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
  [mihaidobrescu1111 = refs #293593]

##### [eea.stringinterp](https://github.com/eea/eea.stringinterp/releases): 1.1 ~ 1.2

* Change: Replace Python linting to ruff
  [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
  [mihaidobrescu1111 = refs #293593]

### Internal

- .gitignore - [Alin Voinea -  [`96083a2`](https://github.com/eea/eea-website-backend/commit/96083a23809625aed5155ba4840848469196116a)]
- chore: Add possibility to connect to alpha PostgreSQL in dev environment - [Alin Voinea -  [`2d5ff83`](https://github.com/eea/eea-website-backend/commit/2d5ff83e09a42dba2330f6eccecba6bca4081b9f)]
- chore: Add pas.plugins.eea to development environment - [Alin Voinea -  [`a4c2c04`](https://github.com/eea/eea-website-backend/commit/a4c2c044bce8abe826eae51117837ac4d5bcc1b7)]
- chore: Add eea.api.glossary to dev environment - [Alin Voinea -  [`9bc2323`](https://github.com/eea/eea-website-backend/commit/9bc232328459b4349da7ba3b5fef1c91e34158ff)]

## [6.1.3-3](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-3) - 2025-11-17T13:22:41Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.1.3-2 ~ 6.1.3-3 

##### eeacms/plone-backend:[6.1.3-3](https://github.com/eea/plone-backend/releases/tag/6.1.3-3)
###### Dependency updates

###### [eea.api.controlpanel](https://github.com/eea/eea.api.controlpanel/releases): 1.1 ~ 1.2

* Change: Replace Python linting to ruff
 [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
 [mihaidobrescu1111 = refs #293593]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.3 ~ 12.4

* Change: Replace Python linting to ruff
  [mihaidobrescu1111 = refs #286821]
* Change: Add plone6 tests
  [mihaidobrescu1111 = refs #293593]

### Internal

- fix: plone.volto version - refs #288125 - [Calin Vlad -  [`7c56294`](https://github.com/eea/eea-website-backend/commit/7c562941c291fb4e5b25bb0034553158120a397e)]
- Cleanup - [Alin Voinea -  [`ea8504c`](https://github.com/eea/eea-website-backend/commit/ea8504c560290ac3352bbd496f1e06e136ac9919)]
- Release eeacms/plone-backend:6.1.3-3 - [Calin Vlad -  [`9984048`](https://github.com/eea/eea-website-backend/commit/9984048f05a740981edc4aef513e41cda4f0115d)]

## [6.1.3-2](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-2) - 2025-11-13T00:20:48Z

### Internal

- chore: Update dev environment PostgreSQL to 17.5 - [Alin Voinea -  [`dfed289`](https://github.com/eea/eea-website-backend/commit/dfed289d4a55dc1d5f4b4e1462f9b38bff345db5)]
- Upgrade python to 3.12 - [Alin Voinea -  [`82636bb`](https://github.com/eea/eea-website-backend/commit/82636bba8ce8bcd329ae0057fe160f93ba8007bc)]

## [6.1.3-1](https://github.com/eea/eea-website-backend/releases/tag/6.1.3-1) - 2025-10-29T00:54:27Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-21 ~ 6.1.3-2 

##### eeacms/plone-backend:[6.1.3-2](https://github.com/eea/plone-backend/releases/tag/6.1.3-2)
###### Internal

- chore(dev): use Plone 6.1.3 in dev environments - [nileshgulia1 - [`5357f4e`](https://github.com/eea/plone-backend/commit/5357f4e82fbd3a95ab28be14ba6a5cc0ace806c7)]
- fix: provide more retries time - [nileshgulia1 - [`a409531`](https://github.com/eea/plone-backend/commit/a409531778238b04f36be8fbd63ca7ad835a79a0)]
- fix(flaky-tests): provide more retries in tests - [nileshgulia1 - [`ea12247`](https://github.com/eea/plone-backend/commit/ea12247f43adc81b12a8d4886ab508b329314af6)]
- fix(flaky-tests): more tests - [nileshgulia1 - [`fc467af`](https://github.com/eea/plone-backend/commit/fc467afe0f927320b8759afaaca8842282103acf)]
##### eeacms/plone-backend:[6.1.3-1](https://github.com/eea/plone-backend/releases/tag/6.1.3-1)
###### Plone

###### Upgrade 6.0.15 ~ 6.1.3 

* Plone [6.1.3](https://plone.org/download/releases/6.1.3)
* Plone [6.1.2](https://plone.org/download/releases/6.1.2)
* Plone [6.1.1](https://plone.org/download/releases/6.1.1)
* Plone [6.1.1rc2](https://plone.org/download/releases/6.1.1rc2)
* Plone [6.1.1rc1](https://plone.org/download/releases/6.1.1rc1)
* Plone [6.1.0](https://plone.org/download/releases/6.1.0)
* Plone [6.1.0rc1](https://plone.org/download/releases/6.1.0rc1)
* Plone [6.1.0b2](https://plone.org/download/releases/6.1.0b2)
* Plone [6.1.0b1](https://plone.org/download/releases/6.1.0b1)
* Plone [6.1.0a5](https://plone.org/download/releases/6.1.0a5)
* Plone [6.1.0a4](https://plone.org/download/releases/6.1.0a4)
* Plone [6.1.0a3](https://plone.org/download/releases/6.1.0a3)
* Plone [6.1.0a2](https://plone.org/download/releases/6.1.0a2)
* Plone [6.1.0a1](https://plone.org/download/releases/6.1.0a1)
* Plone [6.1.0a1.dev0](https://plone.org/download/releases/6.1.0a1.dev0)

###### Dependency updates

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.7.0 ~ 2.8.0

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.39.1 ~ 0.40.3

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 3.1.1 ~ 3.2.4

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.3.0 ~ 3.4.0

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 5.0.0a2 ~ 5.0.0

###### [z3c.jbot](https://pypi.org/project/z3c.jbot/#changelog): 2.0 ~ 3.1

###### Downgrades 

###### [collective.taxonomy](https://pypi.org/project/collective.taxonomy/#changelog): 3.1 ~ 3.1.7

###### New packages

###### [requests-futures](https://pypi.org/project/requests-futures/#changelog): 1.0.2

###### [sentry.sdk](https://pypi.org/project/sentry.sdk/#changelog): 2.42.1

###### Removed packages

###### [pyasn1](https://pypi.org/project/pyasn1/#changelog): 0.4.2

###### [pyasn1-modules](https://pypi.org/project/pyasn1-modules/#changelog): 0.4.2

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.45.0

###### Internal

- feat: Upgrade to plone 6.1.3 - [Nilesh - [`8c4663f`](https://github.com/eea/plone-backend/commit/8c4663f623dfce260c8917f025aed1907705bdd5)]

### Internal

- chore(dev): use Plone 6.1.3 in dev environments - [nileshgulia1 -  [`55dfe71`](https://github.com/eea/eea-website-backend/commit/55dfe71050583b6537dbfd4d3a2ecbd75247678a)]
- chore(dev): use Plone 6.1.3 in dev environments - [nileshgulia1 -  [`4337927`](https://github.com/eea/eea-website-backend/commit/4337927fcdc4b72fb01531b06b7194da32e94e39)]
- chore(tests): fix tests for plone 6.1 - [nileshgulia1 -  [`fdf7df4`](https://github.com/eea/eea-website-backend/commit/fdf7df407a43fc252ca005dc7fe752b3628b4ce4)]
- fix(tests): plone-site tests for plone 6.1 - [nileshgulia1 -  [`8bcfe94`](https://github.com/eea/eea-website-backend/commit/8bcfe94a4ac0e24ff16b9d5b7447c0047252e6d1)]
- fix tests: create a classic plone distribution - [nileshgulia1 -  [`6e20ab1`](https://github.com/eea/eea-website-backend/commit/6e20ab1ec6fda53761d15865cdd4b1d964829110)]

## [6.0.15-48](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-48) - 2025-10-25T00:09:49Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-20 ~ 6.0.15-21 

##### eeacms/plone-backend:[6.0.15-21](https://github.com/eea/plone-backend/releases/tag/6.0.15-21)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 8.1 ~ 8.2

* Change: Fix: use plone.volto:default profile instead of default-homepage
 [nileshgulia1]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 9.0 ~ 9.1

* Fix: tests for Plone 5
 [ichim-david - refs #292589]


## [6.0.15-47](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-47) - 2025-10-23T23:59:20Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-19 ~ 6.0.15-20 

##### eeacms/plone-backend:[6.0.15-20](https://github.com/eea/plone-backend/releases/tag/6.0.15-20)
###### Internal

- fix: security CVE vulnerability on lib2xml - [nileshgulia1 - [`f7b734c`](https://github.com/eea/plone-backend/commit/f7b734c11b574ee0018c26864e4ce5e44001eb89)]


## [6.0.15-46](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-46) - 2025-10-22T15:15:31Z

### Internal

- skip non-prod tags - [valentinab25 -  [`5cb522b`](https://github.com/eea/eea-website-backend/commit/5cb522b74c5d646511e4e77ec62959f959ca705c)]

## [6.0.15-45](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-45) - 2025-10-08T17:11:14Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-18 ~ 6.0.15-19 

##### eeacms/plone-backend:[6.0.15-19](https://github.com/eea/plone-backend/releases/tag/6.0.15-19)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 8.4 ~ 9.0

* Fix: teaser block serializer to not clear href for non-http urls
 [ichim-david - refs #292589]
* Breaking: drop testing for Plone 5 that used plone.restapi 8.x
 Version 8 was deprecated in 2023
 [ichim-david - refs #292589]

### Internal

- chore: Do not restart memcached dev container on reboot - [Alin Voinea -  [`098185f`](https://github.com/eea/eea-website-backend/commit/098185f6bfce5f0dd5ea12d84209d85ae1bc2038)]

## [6.0.15-44](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-44) - 2025-09-23T07:27:22Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 12.1 ~ 12.2

* Bug fix: Fix dedupe_data to handle also data sources without link
  [dobri1408 - refs ##292196]


## [6.0.15-43](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-43) - 2025-08-28T09:48:16Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.2 ~ 12.3

* Fix: Broken release


## [6.0.15-42](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-42) - 2025-08-27T23:14:26Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.1 ~ 12.2

* Change: fix csv file data decoding
  [razvanMiu]


## [6.0.15-41](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-41) - 2025-08-27T14:57:32Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 12.0 ~ 12.1

* Change: Add upgrade steps for version 12.x
  [razvanMiu]

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 1.9 ~ 2.0

* Change: fix csv file data decoding
  [razvanMiu]

### Internal

- Staging moved to kubernetes, no auto-upgrade for now - [Alin Voinea -  [`5d0680b`](https://github.com/eea/eea-website-backend/commit/5d0680b59ff3778a763d2a1f8203e471866dcd18)]

## [6.0.15-40](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-40) - 2025-08-20T23:47:47Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-17 ~ 6.0.15-18 

##### eeacms/plone-backend:[6.0.15-18](https://github.com/eea/plone-backend/releases/tag/6.0.15-18)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 8.3 ~ 8.4

* Change: feat: Control Navigation Settings TTW - refs #288509
 [avoinea]


## [6.0.15-39](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-39) - 2025-08-20T16:56:27Z

### Dependency updates

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 1.8 ~ 1.9

* Change: Limit delimiters to specific characters
  [razvanMiu]


## [6.0.15-38](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-38) - 2025-08-20T16:16:53Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-16 ~ 6.0.15-17 

##### eeacms/plone-backend:[6.0.15-17](https://github.com/eea/plone-backend/releases/tag/6.0.15-17)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 8.2 ~ 8.3

* Change: Release
 [dobri1408]

### Dependency updates

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 1.7 ~ 1.8

* Change: fix 'no data provided' soer indicator
  [razvanMiu]


## [6.0.15-37](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-37) - 2025-08-11T23:45:04Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-15 ~ 6.0.15-16 

##### eeacms/plone-backend:[6.0.15-16](https://github.com/eea/plone-backend/releases/tag/6.0.15-16)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 8.1 ~ 8.2

* Change: Release with an older python 3 version
 [valentinab25]


## [6.0.15-36](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-36) - 2025-08-05T23:47:02Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-14 ~ 6.0.15-15 

##### eeacms/plone-backend:[6.0.15-15](https://github.com/eea/plone-backend/releases/tag/6.0.15-15)
###### Internal

- the username is not eeacms - [valentinab25 - [`38093a9`](https://github.com/eea/plone-backend/commit/38093a9f5222ec3642c79fb65ebf12e836da7009)]


## [6.0.15-35](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-35) - 2025-08-05T08:46:08Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-13 ~ 6.0.15-14 

##### eeacms/plone-backend:[6.0.15-14](https://github.com/eea/plone-backend/releases/tag/6.0.15-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 8.0 ~ 8.1

* Change: fix(upgrade): for images, allowing also to run @@image-migrate script
 [ichim-david]


## [6.0.15-34](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-34) - 2025-08-01T23:51:46Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-12 ~ 6.0.15-13 

##### eeacms/plone-backend:[6.0.15-13](https://github.com/eea/plone-backend/releases/tag/6.0.15-13)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.2 ~ 8.0

* Create method to update all backend:8080 to resolveuid
 [dobri1408 - refs #290024]
* Feature: added migration script for `item`, `teaser` and `hero`
 to new attachedimage array of object like object_browser widget
 [ichim-david refs #254622]


## [6.0.15-32](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-32) - 2025-07-28T19:54:27Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 12.0 ~ 12.1

* Bug fix: Normalize all divider spacing to M size
  [avoinea - refs #289543]


## [6.0.15-31](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-31) - 2025-07-25T11:18:48Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 11.1 ~ 12.0

* Bug fix: Fix spacing around figures by adding extra dividers
  [dobri1408 - refs #289543]


## [6.0.15-30](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-30) - 2025-07-23T23:42:09Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-11 ~ 6.0.15-12 

##### eeacms/plone-backend:[6.0.15-12](https://github.com/eea/plone-backend/releases/tag/6.0.15-12)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.4 ~ 1.5


## [6.0.15-29](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-29) - 2025-07-07T23:13:23Z

### Dependency updates

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 1.6 ~ 1.7

* Change: soer_miniature improved logic
  [razvanMiu]


## [6.0.15-28](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-28) - 2025-07-03T23:15:19Z

### Dependency updates

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 1.5 ~ 1.6

* Change: pin kaleido version to 0.2.1
* Refactor: soer_miniature adapter logic (new step functions, data trimming, axis ranges)
  [razvanMiu]


## [6.0.15-27](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-27) - 2025-06-20T23:13:35Z

### Internal

- Added Makefile-ci trying to simplify installation for ci plone instance - [David Ichim -  [`6a428b3`](https://github.com/eea/eea-website-backend/commit/6a428b300c39e83751141834e7fbfb80d0b539e2)]
- added uv in more places - [David Ichim -  [`5e441dc`](https://github.com/eea/eea-website-backend/commit/5e441dc3ed3a5420e056ad46fcf3722eb0254c06)]
- use uv pip instead of bin/pip - [David Ichim -  [`a53c96b`](https://github.com/eea/eea-website-backend/commit/a53c96bc4112c91a7fa24507a4fa1c8c55ab7a0b)]
- use uv pip instead of bin/pip 2 - [David Ichim -  [`941aead`](https://github.com/eea/eea-website-backend/commit/941aeaddf3fbf1dce639480f2c0e3d07a316e460)]
- use uv venv - [David Ichim -  [`0105998`](https://github.com/eea/eea-website-backend/commit/01059981a6602ee4c8545b50664005557a3dbea3)]

## [6.0.15-26](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-26) - 2025-06-12T23:13:03Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 11.0 ~ 11.1

* Bug fix: update links to figures on new versions of indicators
  [dobri1408 - refs #282960]
* Bug fix: when new version indicator is renamed, it does not replace old one when published
  [dobri1408 - refs #263578]


## [6.0.15-25](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-25) - 2025-06-11T18:35:02Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-10 ~ 6.0.15-11 

##### eeacms/plone-backend:[6.0.15-11](https://github.com/eea/plone-backend/releases/tag/6.0.15-11)
###### Dependency updates

###### [eea.api.glossary](https://pypi.org/project/eea.api.glossary/#changelog): 1.2 ~ 1.5


## [6.0.15-23](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-23) - 2025-06-03T14:28:05Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-9 ~ 6.0.15-10 

##### eeacms/plone-backend:[6.0.15-10](https://github.com/eea/plone-backend/releases/tag/6.0.15-10)
###### Dependency updates

###### Downgrades 

###### [collective.regenv](https://pypi.org/project/collective.regenv/#changelog): 1.0.1dev2 ~ 1.0.0

###### New packages

###### [eea.api.controlpanel](https://github.com/eea/eea.api.controlpanel): 1.1

###### Internal

- Release eea.api.controlpanel 1.1. Revert collective.regenv to 1.0.0 - [Alin Voinea - [`4c4ecdd`](https://github.com/eea/plone-backend/commit/4c4ecddf5d188f38267a97886d4b9004568bebf4)]

### Dependency updates

##### [rss-provider](https://pypi.org/project/rss-provider/#changelog): 1.0.0 ~ 1.1.0

### Internal

- Release rss-provider 1.1.0 - [Alin Voinea -  [`fd40193`](https://github.com/eea/eea-website-backend/commit/fd40193bd7e03feabcc5629cdf3a91043b637985)]

## [6.0.15-22](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-22) - 2025-06-02T23:12:45Z

### Dependency updates

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 1.3 ~ 1.4

* Change: update soer_miniature preview adapter
  [razvanMiu]

#### Removed packages

##### [Products.CMFEditions](https://pypi.org/project/Products.CMFEditions/#changelog): 4.0.2

### Internal

- Release Products.CMFEditions 4.0.5 - [Alin Voinea -  [`5a14c9f`](https://github.com/eea/eea-website-backend/commit/5a14c9f6fff4551a4008b1de9f62de31b55588ca)]

## [6.0.15-21](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-21) - 2025-05-29T23:13:35Z

### Dependency updates

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 1.2 ~ 1.3

* Change: Add preview adapter
  [razvanMiu]


## [6.0.15-20](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-20) - 2025-05-28T14:09:03Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-8 ~ 6.0.15-9 

##### eeacms/plone-backend:[6.0.15-9](https://github.com/eea/plone-backend/releases/tag/6.0.15-9)
###### Internal

- chore: [JENKINS] remove debug - [valentinab25 - [`120747d`](https://github.com/eea/plone-backend/commit/120747d888aafb924da8483e0e7d86b97bdd3802)]

### Internal

- Update run.sh - [Silviu -  [`431de01`](https://github.com/eea/eea-website-backend/commit/431de0195a12565542d8919fa2901671d7c57281)]

## [6.0.15-19](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-19) - 2025-05-21T13:58:56Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-7 ~ 6.0.15-8 

##### eeacms/plone-backend:[6.0.15-8](https://github.com/eea/plone-backend/releases/tag/6.0.15-8)
###### Dependency updates

###### [collective.regenv](https://pypi.org/project/collective.regenv/#changelog): 1.0.0 ~ 1.0.1dev2

###### Internal

- Release collective.regenv 1.0.1dev2 - [Alin Voinea - [`32572dd`](https://github.com/eea/plone-backend/commit/32572dd4a4f259dcbefc0159f73ddc19232fd755)]

### Internal

- Develop collective.regenv - [Alin Voinea -  [`3e55f90`](https://github.com/eea/eea-website-backend/commit/3e55f909666dfc5ae73c30e280a44a7648bbca8a)]

## [6.0.15-18](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-18) - 2025-05-13T13:52:18Z

### Dependency updates

#### New packages

##### [rss-provider](https://pypi.org/project/rss-provider/#changelog): 1.0.0

### Internal

- feat: add rss-provider addon - refs #161935 - [Nilesh -  [`f107be4`](https://github.com/eea/eea-website-backend/commit/f107be454f926a5c050b122ad3ff33e42653ad09)]

## [6.0.15-17](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-17) - 2025-05-12T23:20:40Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.5 ~ 12.0

* Change: Upgrade step to transform Visualizations to use resolveuid in providerurl
  [dobri1408 - refs #279158]
* Breaking: Refactor Visualisation
  [razvanMiu - refs ]

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 1.1 ~ 1.2

* Change: Add theme property
  [razvanMiu]


## [6.0.15-16](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-16) - 2025-05-12T17:06:06Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.5 ~ 12.0

* Change: Upgrade step to transform Visualizations to use resolveuid in providerurl
  [dobri1408 - refs #279158]
* Breaking: Refactor Visualisation
  [razvanMiu - refs ]

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 1.1 ~ 1.2

* Change: Add theme property
  [razvanMiu]


## [6.0.15-15](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-15) - 2025-05-11T23:17:41Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.5 ~ 12.0

* Change: Upgrade step to transform Visualizations to use resolveuid in providerurl
  [dobri1408 - refs #279158]
* Breaking: Refactor Visualisation
  [razvanMiu - refs ]

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 1.1 ~ 1.2

* Change: Add theme property
  [razvanMiu]


## [6.0.15-14](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-14) - 2025-05-10T23:16:36Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.5 ~ 12.0

* Change: Upgrade step to transform Visualizations to use resolveuid in providerurl
  [dobri1408 - refs #279158]
* Breaking: Refactor Visualisation
  [razvanMiu - refs ]

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 1.1 ~ 1.2

* Change: Add theme property
  [razvanMiu]


## [6.0.15-13](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-13) - 2025-05-09T23:17:05Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.5 ~ 12.0

* Change: Upgrade step to transform Visualizations to use resolveuid in providerurl
  [dobri1408 - refs #279158]
* Breaking: Refactor Visualisation
  [razvanMiu - refs ]

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 1.1 ~ 1.2

* Change: Add theme property
  [razvanMiu]


## [6.0.15-12](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-12) - 2025-05-08T23:16:32Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.5 ~ 12.0

* Change: Upgrade step to transform Visualizations to use resolveuid in providerurl
  [dobri1408 - refs #279158]
* Breaking: Refactor Visualisation
  [razvanMiu - refs ]

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 1.1 ~ 1.2

* Change: Add theme property
  [razvanMiu]


## [6.0.15-11](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-11) - 2025-05-07T18:21:47Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.5 ~ 12.0

* Change: Upgrade step to transform Visualizations to use resolveuid in providerurl
  [dobri1408 - refs #279158]
* Breaking: Refactor Visualisation
  [razvanMiu - refs ]

##### [eea.plotly](https://github.com/eea/eea.plotly/releases): 1.1 ~ 1.2

* Change: Add theme property
  [razvanMiu]


## [6.0.15-10](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-10) - 2025-04-30T23:52:16Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-6 ~ 6.0.15-7 

##### eeacms/plone-backend:[6.0.15-7](https://github.com/eea/plone-backend/releases/tag/6.0.15-7)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 5.1 ~ 5.3

* Bug fix: Fix creators_fullname and contributors_fullname metadata
 [avoinea - refs #284007]

* Feature: Expose creators_fullname and contributors_fullname as read-only metadata
 [tedw87 - refs #284007]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.1 ~ 7.2

* Feature: Add email field to Users vocabulary
 [tedw87 - refs #274362]


## [6.0.15-9](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-9) - 2025-04-28T16:18:01Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-4 ~ 6.0.15-6 

##### eeacms/plone-backend:[6.0.15-6](https://github.com/eea/plone-backend/releases/tag/6.0.15-6)
###### Internal

- Update release_arm64.yml - [Eduard Fironda - [`3d9a41f`](https://github.com/eea/plone-backend/commit/3d9a41fb0bcb6d10528b0b3f3a6d967544ab5214)]
##### eeacms/plone-backend:[6.0.15-5](https://github.com/eea/plone-backend/releases/tag/6.0.15-5)
###### Internal

- Release plone.restapi 9.13.5 - refs #287071 - [Alin Voinea - [`8f7b0c9`](https://github.com/eea/plone-backend/commit/8f7b0c9331c1a792cd248c8fd940b7f654909d44)]


## [6.0.15-8](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-8) - 2025-04-25T14:21:05Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-3 ~ 6.0.15-4 

##### eeacms/plone-backend:[6.0.15-4](https://github.com/eea/plone-backend/releases/tag/6.0.15-4)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.3 ~ 1.4


## [6.0.15-7](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-7) - 2025-04-24T14:59:53Z

### Internal

- fix: Do not upgrade staging on beta / alpha releases - [alin -  [`a890973`](https://github.com/eea/eea-website-backend/commit/a8909730f20dcbd83a8667b9db2b4336fcf1f300)]

## [6.0.15-6](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-6) - 2025-04-14T23:16:29Z

### Internal

- chore: Build and Push ARM Docker Image with GitHub Actions - [Eduard Fironda -  [`ac10e02`](https://github.com/eea/eea-website-backend/commit/ac10e02535b4fded4723588e22307cda88db835b)]

## [6.0.15-5](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-5) - 2025-04-13T23:49:56Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-2 ~ 6.0.15-3 

##### eeacms/plone-backend:[6.0.15-3](https://github.com/eea/plone-backend/releases/tag/6.0.15-3)
###### Dependency updates

###### New packages

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 2.0.0rc3

###### Internal

- Release pas.plugins.authomatic 2.0.0rc3 - [alin - [`6c9e42b`](https://github.com/eea/plone-backend/commit/6c9e42b009bbf8cf008030023dbeee56ff9e1ebe)]


## [6.0.15-4](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-4) - 2025-04-11T23:16:29Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 10.2 ~ 11.0

* Refactor: Switch indicator figure blocks to embed_content
  [dobri1408 - refs #274326]


## [6.0.15-3](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-3) - 2025-04-11T17:01:40Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.15-1 ~ 6.0.15-2 

##### eeacms/plone-backend:[6.0.15-2](https://github.com/eea/plone-backend/releases/tag/6.0.15-2)
###### Dependency updates

###### Removed packages

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 2.0.0rc2

###### Internal

- fix: TypeError: argument of type 'bool' is not iterable - refs #286733 - [Alin Voinea - [`0909018`](https://github.com/eea/plone-backend/commit/09090185584cff84b646564b5913d8608e0716f9)]


## [6.0.15-2](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-2) - 2025-04-09T23:20:44Z

### Internal

- chore: Upgrade dev environment to Plone 6.0.15 - [Alin Voinea -  [`23a148c`](https://github.com/eea/eea-website-backend/commit/23a148c86ea1b0bddcb4857d62ba420663187ec9)]

## [6.0.15-1](https://github.com/eea/eea-website-backend/releases/tag/6.0.15-1) - 2025-04-09T16:13:21Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.15-1 

##### eeacms/plone-backend:[6.0.15-1](https://github.com/eea/plone-backend/releases/tag/6.0.15-1)
###### Plone

###### Upgrade 6.0.14 ~ 6.0.15 

* Plone [6.0.15](https://plone.org/download/releases/6.0.15)
* Plone [6.0.15rc2](https://plone.org/download/releases/6.0.15rc2)
* Plone [6.0.15rc1](https://plone.org/download/releases/6.0.15rc1)

###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.4.0 ~ 2.0.0rc2

###### Internal

- Release Plone 6.0.15 - [Alin Voinea - [`f94d45e`](https://github.com/eea/plone-backend/commit/f94d45e833b9c204eb8654429dc0177ef9029584)]
##### eeacms/plone-backend:[6.0.14-1](https://github.com/eea/plone-backend/releases/tag/6.0.14-1)
###### Plone

###### Upgrade 6.0.13 ~ 6.0.14 

* Plone [6.0.14](https://plone.org/download/releases/6.0.14)

###### Dependency updates

###### [PyYAML](https://pypi.org/project/PyYAML/#changelog): 6.0.1 ~ 6.0.2

###### [elastic-transport](https://pypi.org/project/elastic-transport/#changelog): 8.15.0 ~ 8.17.1

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.15.1 ~ 8.17.2

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.37.0 ~ 0.39.1

###### [pyasn1-modules](https://pypi.org/project/pyasn1-modules/#changelog): 0.4.1 ~ 0.4.2

###### Internal

- Build and Push ARM Docker Image with GitHub Actions - [Eddie - [`b702fe9`](https://github.com/eea/plone-backend/commit/b702fe94ebc1a8371fc7f5bd045346987eaba225)]
- fix indentation - [Eddie - [`7d0f8ba`](https://github.com/eea/plone-backend/commit/7d0f8ba34a85f5b66c460c8148ad7158d9296c83)]
- Release plone-backend 6.0.14 - [Alin Voinea - [`f4fcf2f`](https://github.com/eea/plone-backend/commit/f4fcf2fc6d6495508c6bc7a8c9d2d3c8295fff70)]
##### eeacms/plone-backend:[6.0.13-20](https://github.com/eea/plone-backend/releases/tag/6.0.13-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.0 ~ 7.1

* Change: Make upgrade step for svg update more efficent - refs #276995
 [avoinea]
##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.14-1](https://github.com/eea/eea-website-backend/releases/tag/6.0.14-1) - 2025-04-09T13:51:41Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.14-1 

##### eeacms/plone-backend:[6.0.14-1](https://github.com/eea/plone-backend/releases/tag/6.0.14-1)
###### Plone

###### Upgrade 6.0.13 ~ 6.0.14 

* Plone [6.0.14](https://plone.org/download/releases/6.0.14)

###### Dependency updates

###### [PyYAML](https://pypi.org/project/PyYAML/#changelog): 6.0.1 ~ 6.0.2

###### [elastic-transport](https://pypi.org/project/elastic-transport/#changelog): 8.15.0 ~ 8.17.1

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.15.1 ~ 8.17.2

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.37.0 ~ 0.39.1

###### [pyasn1-modules](https://pypi.org/project/pyasn1-modules/#changelog): 0.4.1 ~ 0.4.2

###### Internal

- Build and Push ARM Docker Image with GitHub Actions - [Eddie - [`b702fe9`](https://github.com/eea/plone-backend/commit/b702fe94ebc1a8371fc7f5bd045346987eaba225)]
- fix indentation - [Eddie - [`7d0f8ba`](https://github.com/eea/plone-backend/commit/7d0f8ba34a85f5b66c460c8148ad7158d9296c83)]
- Release plone-backend 6.0.14 - [Alin Voinea - [`f4fcf2f`](https://github.com/eea/plone-backend/commit/f4fcf2fc6d6495508c6bc7a8c9d2d3c8295fff70)]
##### eeacms/plone-backend:[6.0.13-20](https://github.com/eea/plone-backend/releases/tag/6.0.13-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.0 ~ 7.1

* Change: Make upgrade step for svg update more efficent - refs #276995
 [avoinea]
##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-52](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-52) - 2025-04-08T23:19:20Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-20 

##### eeacms/plone-backend:[6.0.13-20](https://github.com/eea/plone-backend/releases/tag/6.0.13-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.0 ~ 7.1

* Change: Make upgrade step for svg update more efficent - refs #276995
 [avoinea]
##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-51](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-51) - 2025-04-07T23:18:19Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-20 

##### eeacms/plone-backend:[6.0.13-20](https://github.com/eea/plone-backend/releases/tag/6.0.13-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.0 ~ 7.1

* Change: Make upgrade step for svg update more efficent - refs #276995
 [avoinea]
##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-50](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-50) - 2025-04-06T23:20:28Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-20 

##### eeacms/plone-backend:[6.0.13-20](https://github.com/eea/plone-backend/releases/tag/6.0.13-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.0 ~ 7.1

* Change: Make upgrade step for svg update more efficent - refs #276995
 [avoinea]
##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-49](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-49) - 2025-04-05T23:19:07Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-20 

##### eeacms/plone-backend:[6.0.13-20](https://github.com/eea/plone-backend/releases/tag/6.0.13-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.0 ~ 7.1

* Change: Make upgrade step for svg update more efficent - refs #276995
 [avoinea]
##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-48](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-48) - 2025-04-04T23:19:35Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-20 

##### eeacms/plone-backend:[6.0.13-20](https://github.com/eea/plone-backend/releases/tag/6.0.13-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.0 ~ 7.1

* Change: Make upgrade step for svg update more efficent - refs #276995
 [avoinea]
##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-47](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-47) - 2025-04-03T23:22:31Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-20 

##### eeacms/plone-backend:[6.0.13-20](https://github.com/eea/plone-backend/releases/tag/6.0.13-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.0 ~ 7.1

* Change: Make upgrade step for svg update more efficent - refs #276995
 [avoinea]
##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-46](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-46) - 2025-04-02T23:20:06Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-20 

##### eeacms/plone-backend:[6.0.13-20](https://github.com/eea/plone-backend/releases/tag/6.0.13-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.0 ~ 7.1

* Change: Make upgrade step for svg update more efficent - refs #276995
 [avoinea]
##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-45](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-45) - 2025-04-01T23:51:31Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-20 

##### eeacms/plone-backend:[6.0.13-20](https://github.com/eea/plone-backend/releases/tag/6.0.13-20)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 7.0 ~ 7.1

* Change: Make upgrade step for svg update more efficent - refs #276995
 [avoinea]
##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-44](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-44) - 2025-03-31T23:19:50Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-43](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-43) - 2025-03-30T23:22:35Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-42](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-42) - 2025-03-30T00:21:22Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-41](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-41) - 2025-03-29T00:18:38Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-40](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-40) - 2025-03-28T00:19:56Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-39](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-39) - 2025-03-27T00:20:12Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-38](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-38) - 2025-03-26T00:20:50Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-37](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-37) - 2025-03-25T00:20:02Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-36](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-36) - 2025-03-22T00:20:45Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-35](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-35) - 2025-03-21T00:19:16Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-34](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-34) - 2025-03-20T00:21:27Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-33](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-33) - 2025-03-19T00:19:17Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-32](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-32) - 2025-03-18T00:18:11Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-31](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-31) - 2025-03-17T00:18:45Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-30](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-30) - 2025-03-16T00:19:22Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-29](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-29) - 2025-03-15T00:21:19Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-28](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-28) - 2025-03-14T00:19:04Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-27](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-27) - 2025-03-13T00:58:44Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-17 ~ 6.0.13-19 

##### eeacms/plone-backend:[6.0.13-19](https://github.com/eea/plone-backend/releases/tag/6.0.13-19)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.2 ~ 1.3
##### eeacms/plone-backend:[6.0.13-18](https://github.com/eea/plone-backend/releases/tag/6.0.13-18)
###### Dependency updates

###### [pas.plugins.eea](https://pypi.org/project/pas.plugins.eea/#changelog): 1.1 ~ 1.2


## [6.0.13-26](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-26) - 2025-03-07T00:16:23Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.4 ~ 11.5

* Change: Don't remove embed_content block data
  [razvanMiu]


## [6.0.13-25](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-25) - 2025-03-06T00:18:17Z

### Dependency updates

#### New packages

##### [eea.plotly](https://github.com/eea/eea.plotly): 1.1

### Internal

- Release eea.plotly 1.1 - [alin -  [`26c3f37`](https://github.com/eea/eea-website-backend/commit/26c3f37acd9da480e3be2eeadd6b9786ed584a4f)]

## [6.0.13-24](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-24) - 2025-02-28T16:25:41Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-15 ~ 6.0.13-16 

##### eeacms/plone-backend:[6.0.13-16](https://github.com/eea/plone-backend/releases/tag/6.0.13-16)
###### Internal

- Install Products.CMFEditions==4.0.5 - refs #278645 - [Alin Voinea - [`f9be383`](https://github.com/eea/plone-backend/commit/f9be3838d591f0e180ea02dc4b29d6b500310003)]
- fix: Latest setuptool release 75.8.1 break Plone builds - refs #285008 - [alin - [`4dbf8e2`](https://github.com/eea/plone-backend/commit/4dbf8e2725360e6a370c1e13f16994c9206bc224)]
- setuptool workaround

refs #285008 - [Alexandru Ghica - [`51bb5d4`](https://github.com/eea/plone-backend/commit/51bb5d4936d9094d96fcb4ccca77608bdd7a9953)]
- revert - [Alexandru Ghica - [`dd9c0e4`](https://github.com/eea/plone-backend/commit/dd9c0e4740aa24f54fc7eae3377f145095adfd44)]

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 10.1 ~ 10.2

* Change: Release
  [avoinea]

### Internal

- Cleanup plone.volto from sources.ini - [Alin Voinea -  [`76c6138`](https://github.com/eea/eea-website-backend/commit/76c61388c555b4c49c1d33f13b9570d4d7dc41d4)]
- feat: add zodbpack.conf - [nileshgulia1 -  [`f9fef59`](https://github.com/eea/eea-website-backend/commit/f9fef590a44d33ee9eba72cd96634138124655c9)]
- fix filename - [nileshgulia1 -  [`231c68c`](https://github.com/eea/eea-website-backend/commit/231c68c2e8e2dc9b28921def9131eb5114e22637)]

## [6.0.13-23](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-23) - 2025-02-18T00:58:02Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-14 ~ 6.0.13-15 

##### eeacms/plone-backend:[6.0.13-15](https://github.com/eea/plone-backend/releases/tag/6.0.13-15)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.4 ~ 7.0

* Feature: Improve plone.restapi controlpanel to check cp permissions
 [razvanMiu - ref #282173]
* Fix: Link getRemoteUrl for anonymous users when used as part of global navigation
 [ichim-david - refs #284346]
* Fix: navigation layer registration
 [tiberiuichim]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.3 ~ 11.4

* Change: Develop
  [tiberiuichim]


## [6.0.13-22](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-22) - 2025-02-14T14:41:47Z

### Internal

- feat: Add plone.volto with fix for remote_url within nav (#5)

* feat: Add plone.volto with fix for remote_url within nav

* change: Update plone.volto branch to remote_url_nav_fix_4

The plone.volto branch was updated in develop/sources.ini to point to the `remote_url_nav_fix_4` branch. This is because `remote_url_nav_fix` branch is from release 5 and
we are still on 4

* Install custom plone.volto 4.4.5.dev1 version

* Add comment about custom plone.volto version

---------

Co-authored-by: alin <contact@avoinea.com> - [David Ichim -  [`b01d547`](https://github.com/eea/eea-website-backend/commit/b01d547419c108abd4b14123c989e6f117a59eb7)]

## [6.0.13-21](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-21) - 2025-02-04T16:40:12Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-12 ~ 6.0.13-14 

##### eeacms/plone-backend:[6.0.13-14](https://github.com/eea/plone-backend/releases/tag/6.0.13-14)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.3 ~ 6.4

* Fix: HTML, Slate serializer for resolveuid images
 [avoinea - refs #282435]
##### eeacms/plone-backend:[6.0.13-13](https://github.com/eea/plone-backend/releases/tag/6.0.13-13)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.2 ~ 6.3

* Fix: Context Navigation root_path extract from root_node
 [avoinea - refs #283961]
* Change: Fix Serializer HTML
 [dobri1408 - refs #282435]


## [6.0.13-20](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-20) - 2025-02-04T00:16:35Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.2 ~ 11.3

* Change: Disable transforms when serving html for flourish
  [tiberiuichim]


## [6.0.13-19](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-19) - 2025-01-30T19:24:55Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-11 ~ 6.0.13-12 

##### eeacms/plone-backend:[6.0.13-12](https://github.com/eea/plone-backend/releases/tag/6.0.13-12)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.1 ~ 6.2

* Fix: Add serializer for slate and html blocks refs
 [dobri1408 - refs #282435]
* Feature: add block transformer for contextNavigation
 [nileshgulia1 - refs #282065]
* Feature: add block transformer for versions
 [nileshgulia1 - refs #282065]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.1 ~ 11.2

* Change: Upgrade step to make provider url use resolve uid - refs #279158
  [avoinea]


## [6.0.13-18](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-18) - 2024-12-19T14:01:03Z

### Dependency updates

##### [eea.api.versions](https://github.com/eea/eea.api.versions/releases): 1.0 ~ 1.1

* Removed print statement
  [ichim-david refs #280462]


## [6.0.13-17](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-17) - 2024-12-18T15:37:26Z

### Dependency updates

#### New packages

##### [eea.api.versions](https://github.com/eea/eea.api.versions): 1.0

### Internal

- feat: Add eea.api.versions - refs #280462 - [David Ichim -  [`3331836`](https://github.com/eea/eea-website-backend/commit/333183644f621dc9722234b5cb34231e05fb641a)]

## [6.0.13-16](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-16) - 2024-12-12T00:48:59Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-10 ~ 6.0.13-11 

##### eeacms/plone-backend:[6.0.13-11](https://github.com/eea/plone-backend/releases/tag/6.0.13-11)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 6.0 ~ 6.1

* Fix: large query on context navigation when on layout or add new item.
 We return no results when we have the `Additional files` variation set
 since it has potential to have a very large number of items.
 [ichim-david - refs #280463]
* Feature: Add `Language` querystring field in order to be able to filter by language in Search block
 [avoinea - refs #281503]


## [6.0.13-15](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-15) - 2024-12-07T00:17:34Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 11.0 ~ 11.1

* Change: Add serializer/deserializer for JSONField, ref #281589
  [razvanMiu]


## [6.0.13-14](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-14) - 2024-12-05T20:43:01Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-9 ~ 6.0.13-10 

##### eeacms/plone-backend:[6.0.13-10](https://github.com/eea/plone-backend/releases/tag/6.0.13-10)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.8 ~ 6.0

* Change: Fix plone.app.vocabularies.Users to work with Creators and Contributors Field
 [avoinea - refs #274362]
* Fix: Context Navigation title becoming undefined on Edit when deleting a manually added title
 [ichim-david - refs #280463]


## [6.0.13-13](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-13) - 2024-11-29T00:46:59Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-8 ~ 6.0.13-9 

##### eeacms/plone-backend:[6.0.13-9](https://github.com/eea/plone-backend/releases/tag/6.0.13-9)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.5 ~ 5.8

* Feature: added getObjSize info for File portal_type used to get file size information
 [ichim-david - refs #280463]
* Bug fix: fixed title of the initial navigation item when `side_title_nav` isn't set 
 [ichim-david - refs #280463]

* Change: Improve svg upgrade step to know which svgs are fixed and not revisit them
 [avoinea]

* Feature: customized actions endpoint to allow passing of props to the
 actions endpoint
 [ichim-david - refs #271001]
* Feature: customized breadcrumbs endpoint to add portal_type info to the
 items served by the breadcrumbs endpoint
 [ichim-david - refs #271001]


## [6.0.13-12](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-12) - 2024-11-14T00:48:45Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-7 ~ 6.0.13-8 

##### eeacms/plone-backend:[6.0.13-8](https://github.com/eea/plone-backend/releases/tag/6.0.13-8)
###### Dependency updates

###### [pas.plugins.ldap](https://pypi.org/project/pas.plugins.ldap/#changelog): 1.8.3.dev3 ~ 1.8.3

###### Internal

- Release pas.plugins.ldap 1.8.3 - [Alin Voinea - [`2abae20`](https://github.com/eea/plone-backend/commit/2abae20c9f7d6883f84d39e8bf87b01cf91d1401)]


## [6.0.13-11](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-11) - 2024-11-11T20:08:05Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 9.9 ~ 10.1

* Bug fix: Indicator new version should not create .2, .3 copies it should always point to .1 version if it exists
  [avoinea - refs #279130]

* Bug fix: Add serializer IndicatorObjectPrimaryFieldTarget to resolve links to marked_for_deletion indicators
  [avoinea - refs #280157]

### Internal

- Release eea.dexterity.indicators 10.1 - [alin -  [`debe7c1`](https://github.com/eea/eea-website-backend/commit/debe7c1c867545270ff1bda629de8cbd1c33a961)]

## [6.0.13-10](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-10) - 2024-11-07T00:49:29Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-6 ~ 6.0.13-7 

##### eeacms/plone-backend:[6.0.13-7](https://github.com/eea/plone-backend/releases/tag/6.0.13-7)
###### Internal

- Release plone.restapi 9.8.4 - refs #278606 - [alin - [`7eb5569`](https://github.com/eea/plone-backend/commit/7eb55697078203fb71c544497095a371bc9b4591)]

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 9.8 ~ 9.9

* Bug fix: SearchableText for ims_indicator to include tags 
  [avoinea - refs #279540]


## [6.0.13-9](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-9) - 2024-11-01T00:46:43Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-5 ~ 6.0.13-6 

##### eeacms/plone-backend:[6.0.13-6](https://github.com/eea/plone-backend/releases/tag/6.0.13-6)
###### Internal

- Release plone.restapi 9.8.2 - refs #278606 - [alin - [`52f62e1`](https://github.com/eea/plone-backend/commit/52f62e155b4c3f3c1870f3ecc46b13e7ecd35d1c)]


## [6.0.13-8](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-8) - 2024-10-31T00:14:56Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 10.6 ~ 11.0

* Change: Refactor Visualisation serializers
  [razvanMiu - refs #274326]


## [6.0.13-7](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-7) - 2024-10-21T23:17:46Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 10.5 ~ 10.6

* Change: Add embed_content block serializer
  [razvanMiu - refs #274326]


## [6.0.13-6](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-6) - 2024-10-18T23:51:28Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-4 ~ 6.0.13-5 

##### eeacms/plone-backend:[6.0.13-5](https://github.com/eea/plone-backend/releases/tag/6.0.13-5)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.4 ~ 5.5

* Change: Fix broken brain error at the upgrade svg step - refs #276995
 [avoinea]


## [6.0.13-5](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-5) - 2024-10-17T23:47:33Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-3 ~ 6.0.13-4 

##### eeacms/plone-backend:[6.0.13-4](https://github.com/eea/plone-backend/releases/tag/6.0.13-4)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 4.3 ~ 5.1

* Fix: disable other_organisations behavior on all content types
 [laszlocseh]


## [6.0.13-4](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-4) - 2024-10-15T23:48:17Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-2 ~ 6.0.13-3 

##### eeacms/plone-backend:[6.0.13-3](https://github.com/eea/plone-backend/releases/tag/6.0.13-3)
###### Dependency updates

###### New packages

###### [collective.regenv](https://pypi.org/project/collective.regenv/#changelog): 1.0.0

###### Internal

- Add collective.regenv 1.0.0 - refs #270766 - [Alin Voinea - [`eb10bfa`](https://github.com/eea/plone-backend/commit/eb10bfa30e666f76386a4c6862aeef52b6835915)]


## [6.0.13-3](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-3) - 2024-10-11T23:15:06Z

### Internal

- chore: Upgrade develop environment to Plone 6.0.13 - [alin -  [`cd07f3b`](https://github.com/eea/eea-website-backend/commit/cd07f3b2a1323bb59f0ca8948ec116eb9346c1c7)]

## [6.0.13-2](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-2) - 2024-10-09T23:47:29Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.13-1 ~ 6.0.13-2 

##### eeacms/plone-backend:[6.0.13-2](https://github.com/eea/plone-backend/releases/tag/6.0.13-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.3 ~ 5.4

* Fix: Create a content upgrade script to fix SVGs display 
 [@dobri1408 - refs #276995]


## [6.0.13-1](https://github.com/eea/eea-website-backend/releases/tag/6.0.13-1) - 2024-10-08T23:48:10Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-15 ~ 6.0.13-1 

##### eeacms/plone-backend:[6.0.13-1](https://github.com/eea/plone-backend/releases/tag/6.0.13-1)
###### Plone

###### Upgrade 6.0.11.1 ~ 6.0.13 

* Plone [6.0.13](https://plone.org/download/releases/6.0.13)
* Plone [6.0.12](https://plone.org/download/releases/6.0.12)
* Plone [6.0.11](https://plone.org/download/releases/6.0.11)
* Plone [6.0.10](https://plone.org/download/releases/6.0.10)
* Plone [6.0.9](https://plone.org/download/releases/6.0.9)
* Plone [6.0.8](https://plone.org/download/releases/6.0.8)
* Plone [6.0.7](https://plone.org/download/releases/6.0.7)
* Plone [6.0.6](https://plone.org/download/releases/6.0.6)
* Plone [6.0.5](https://plone.org/download/releases/6.0.5)
* Plone [6.0.4](https://plone.org/download/releases/6.0.4)
* Plone [6.0.3](https://plone.org/download/releases/6.0.3)
* Plone [6.0.2](https://plone.org/download/releases/6.0.2)
* Plone [6.0.1](https://plone.org/download/releases/6.0.1)
* Plone [6.0.0](https://plone.org/download/releases/6.0.0)
* Plone [6.0.0rc2](https://plone.org/download/releases/6.0.0rc2)
* Plone [6.0.0rc1](https://plone.org/download/releases/6.0.0rc1)
* Plone [6.0.0b3](https://plone.org/download/releases/6.0.0b3)
* Plone [6.0.0b2](https://plone.org/download/releases/6.0.0b2)
* Plone [6.0.0b1](https://plone.org/download/releases/6.0.0b1)
* Plone [6.0.0a6](https://plone.org/download/releases/6.0.0a6)
* Plone [6.0.0a5](https://plone.org/download/releases/6.0.0a5)
* Plone [6.0.0a4](https://plone.org/download/releases/6.0.0a4)
* Plone [6.0.0a3](https://plone.org/download/releases/6.0.0a3)
* Plone [6.0.0a2](https://plone.org/download/releases/6.0.0a2)
* Plone [6.0.0a1](https://plone.org/download/releases/6.0.0a1)
* Plone [6.0.0a1.dev0](https://plone.org/download/releases/6.0.0a1.dev0)
* Plone [5.2.15](https://plone.org/download/releases/5.2.15)
* Plone [5.2.14](https://plone.org/download/releases/5.2.14)
* Plone [5.2.13](https://plone.org/download/releases/5.2.13)
* Plone [5.2.12](https://plone.org/download/releases/5.2.12)
* Plone [5.2.11](https://plone.org/download/releases/5.2.11)
* Plone [5.2.10](https://plone.org/download/releases/5.2.10)
* Plone [5.2.9](https://plone.org/download/releases/5.2.9)
* Plone [5.2.8](https://plone.org/download/releases/5.2.8)
* Plone [5.2.7](https://plone.org/download/releases/5.2.7)
* Plone [5.2.6](https://plone.org/download/releases/5.2.6)
* Plone [5.2.5](https://plone.org/download/releases/5.2.5)
* Plone [5.2.4](https://plone.org/download/releases/5.2.4)
* Plone [5.2.3](https://plone.org/download/releases/5.2.3)
* Plone [5.2.2](https://plone.org/download/releases/5.2.2)
* Plone [5.2.1](https://plone.org/download/releases/5.2.1)
* Plone [5.2.0](https://plone.org/download/releases/5.2.0)
* Plone [5.2rc5](https://plone.org/download/releases/5.2rc5)
* Plone [5.2rc4](https://plone.org/download/releases/5.2rc4)
* Plone [5.2rc3](https://plone.org/download/releases/5.2rc3)
* Plone [5.2rc2](https://plone.org/download/releases/5.2rc2)
* Plone [5.2rc1](https://plone.org/download/releases/5.2rc1)
* Plone [5.2b1](https://plone.org/download/releases/5.2b1)
* Plone [5.2a2](https://plone.org/download/releases/5.2a2)
* Plone [5.2a1](https://plone.org/download/releases/5.2a1)
* Plone [5.1.7](https://plone.org/download/releases/5.1.7)
* Plone [5.1.6](https://plone.org/download/releases/5.1.6)
* Plone [5.1.5](https://plone.org/download/releases/5.1.5)
* Plone [5.1.4](https://plone.org/download/releases/5.1.4)
* Plone [5.1.3](https://plone.org/download/releases/5.1.3)
* Plone [5.1.2](https://plone.org/download/releases/5.1.2)
* Plone [5.1.1](https://plone.org/download/releases/5.1.1)
* Plone [5.1.0](https://plone.org/download/releases/5.1.0)
* Plone [5.1rc2](https://plone.org/download/releases/5.1rc2)
* Plone [5.1rc1](https://plone.org/download/releases/5.1rc1)
* Plone [5.1b4](https://plone.org/download/releases/5.1b4)
* Plone [5.1b3](https://plone.org/download/releases/5.1b3)
* Plone [5.1b2](https://plone.org/download/releases/5.1b2)
* Plone [5.1b1](https://plone.org/download/releases/5.1b1)
* Plone [5.1a2](https://plone.org/download/releases/5.1a2)
* Plone [5.1a1](https://plone.org/download/releases/5.1a1)
* Plone [5.0.10](https://plone.org/download/releases/5.0.10)
* Plone [5.0.9](https://plone.org/download/releases/5.0.9)
* Plone [5.0.8](https://plone.org/download/releases/5.0.8)
* Plone [5.0.7](https://plone.org/download/releases/5.0.7)
* Plone [5.0.6](https://plone.org/download/releases/5.0.6)
* Plone [5.0.5](https://plone.org/download/releases/5.0.5)
* Plone [5.0.4](https://plone.org/download/releases/5.0.4)
* Plone [5.0.3](https://plone.org/download/releases/5.0.3)
* Plone [5.0.2](https://plone.org/download/releases/5.0.2)
* Plone [5.0.1](https://plone.org/download/releases/5.0.1)
* Plone [5.0](https://plone.org/download/releases/5.0)
* Plone [5.0rc3](https://plone.org/download/releases/5.0rc3)
* Plone [5.0rc2](https://plone.org/download/releases/5.0rc2)
* Plone [5.0rc1](https://plone.org/download/releases/5.0rc1)
* Plone [5.0b4](https://plone.org/download/releases/5.0b4)
* Plone [5.0b3](https://plone.org/download/releases/5.0b3)
* Plone [5.0b2](https://plone.org/download/releases/5.0b2)
* Plone [5.0b1](https://plone.org/download/releases/5.0b1)
* Plone [5.0a3](https://plone.org/download/releases/5.0a3)
* Plone [5.0a2](https://plone.org/download/releases/5.0a2)
* Plone [4.3.20](https://plone.org/download/releases/4.3.20)
* Plone [4.3.19](https://plone.org/download/releases/4.3.19)
* Plone [4.3.18](https://plone.org/download/releases/4.3.18)
* Plone [4.3.17](https://plone.org/download/releases/4.3.17)
* Plone [4.3.16](https://plone.org/download/releases/4.3.16)
* Plone [4.3.15](https://plone.org/download/releases/4.3.15)
* Plone [4.3.14](https://plone.org/download/releases/4.3.14)
* Plone [4.3.13](https://plone.org/download/releases/4.3.13)

###### Dependency updates

###### [Authomatic](https://pypi.org/project/Authomatic/#changelog): 1.2.1 ~ 1.3.0

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.6.1 ~ 2.7.0

###### [elastic-transport](https://pypi.org/project/elastic-transport/#changelog): 8.13.0 ~ 8.15.0

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.13.1 ~ 8.15.1

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.36.1 ~ 0.37.0

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 3.0.3 ~ 3.1.1

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.2.3 ~ 3.3.0

###### New packages

###### [pyasn1](https://pypi.org/project/pyasn1/#changelog): 0.4.1

###### [pyasn1-modules](https://pypi.org/project/pyasn1-modules/#changelog): 0.4.1

###### Internal

- feat: Upgrade to Plone 6.0.13 - [alin - [`021a78d`](https://github.com/eea/plone-backend/commit/021a78defa9a1392224cc3d234e90c7be53dfc26)]


## [6.0.11-20](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-20) - 2024-10-08T16:17:07Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-14 ~ 6.0.11-15 

##### eeacms/plone-backend:[6.0.11-15](https://github.com/eea/plone-backend/releases/tag/6.0.11-15)
###### Internal

- Upgrade to plone.volto 4.4.3 in order to fix #278170 - [alin - [`4f8a79b`](https://github.com/eea/plone-backend/commit/4f8a79b93b75c63c4012270f9adecef22d68b784)]


## [6.0.11-19](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-19) - 2024-10-08T12:02:31Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-13 ~ 6.0.11-14 

##### eeacms/plone-backend:[6.0.11-14](https://github.com/eea/plone-backend/releases/tag/6.0.11-14)
###### Internal

- Pinned Products.CMFCore to version 3.6 - [Alexandru Ghica - [`cb431ab`](https://github.com/eea/plone-backend/commit/cb431ab9019670d34ea2e0706a26b69711f88168)]
- Update requirements.txt - [Alexandru Ghica - [`b0edbab`](https://github.com/eea/plone-backend/commit/b0edbab923ef2cb8723ee3d36f5adc2dfc1ae013)]
- Revert "Update requirements.txt"

This reverts commit b0edbab923ef2cb8723ee3d36f5adc2dfc1ae013. - [alin - [`3e65d11`](https://github.com/eea/plone-backend/commit/3e65d11e1359c135cb10d00228283c52054663b8)]
- Revert "Pinned Products.CMFCore to version 3.6"

This reverts commit cb431ab9019670d34ea2e0706a26b69711f88168. - [alin - [`3a39d74`](https://github.com/eea/plone-backend/commit/3a39d74dc642de814b48a98cdc122189e0a68c5d)]
- Upgrade to Products.CMFCore 3.6 to fix sharing issues - refs #277938 - [alin - [`0adc80c`](https://github.com/eea/plone-backend/commit/0adc80cdc206731ecb58f0be428446fdc08fd55c)]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 10.4 ~ 10.5

* Change: Disable Diazo Theming for flourish browser view 
  [@tiberiuichim]


## [6.0.11-18](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-18) - 2024-10-04T10:13:03Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-12 ~ 6.0.11-13 

##### eeacms/plone-backend:[6.0.11-13](https://github.com/eea/plone-backend/releases/tag/6.0.11-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 4.2 ~ 4.3

* Change: Fix other organisations metadata
 [avoinea]


## [6.0.11-17](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-17) - 2024-09-16T23:16:14Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 10.3 ~ 10.4

* Change: Develop
  [iugin]


## [6.0.11-16](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-16) - 2024-08-24T00:09:45Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-11 ~ 6.0.11-12 

##### eeacms/plone-backend:[6.0.11-12](https://github.com/eea/plone-backend/releases/tag/6.0.11-12)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.2 ~ 5.3

* Change: Develop
 [tiberiuichim]

### Internal

- chore: Fix psycopg2 version for dev environments - [Alin Voinea -  [`b05a1a4`](https://github.com/eea/eea-website-backend/commit/b05a1a47a4de3c930e496b074ecf1278fd56afd6)]

## [6.0.11-15](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-15) - 2024-08-22T23:24:20Z

### Internal

- fix: Develop python3.11, gcc 13 - [Alin V -  [`755f8b1`](https://github.com/eea/eea-website-backend/commit/755f8b1c5704a874d7387f4f43ca2379a2a8f865)]

## [6.0.11-14](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-14) - 2024-08-19T23:50:36Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-10 ~ 6.0.11-11 

##### eeacms/plone-backend:[6.0.11-11](https://github.com/eea/plone-backend/releases/tag/6.0.11-11)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.1 ~ 5.2

* Feature: Check for permissions when serializing restricted blocks
 [razvanMiu - refs #273963]
* Feature: Customized context navigation endpoint to filter portal_type
 [ichim-david - refs #270999]
* Fix: Depth of context navigation endpoint by passing depth parameter
 [ichim-david - refs #270999]


## [6.0.11-13](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-13) - 2024-08-05T23:18:13Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 9.7 ~ 9.8

* Change: Update interfaces.py to include dividers as default layout - refs 266147
  [avoinea]


## [6.0.11-12](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-12) - 2024-07-31T23:49:18Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-9 ~ 6.0.11-10 

##### eeacms/plone-backend:[6.0.11-10](https://github.com/eea/plone-backend/releases/tag/6.0.11-10)
###### Internal

- fix: Release plone.namedfile==6.3.1 - refs #272819 - [alin - [`716a725`](https://github.com/eea/plone-backend/commit/716a72537dcc66056379c723772e4e5b104ce138)]


## [6.0.11-11](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-11) - 2024-07-29T23:48:17Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-8 ~ 6.0.11-9 

##### eeacms/plone-backend:[6.0.11-9](https://github.com/eea/plone-backend/releases/tag/6.0.11-9)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 4.1 ~ 4.2

* Change: Cleanup code comments and pdb
 [iugin]


## [6.0.11-10](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-10) - 2024-07-25T23:47:33Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-7 ~ 6.0.11-8 

##### eeacms/plone-backend:[6.0.11-8](https://github.com/eea/plone-backend/releases/tag/6.0.11-8)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 4.0 ~ 4.1

* Change: Fix: Latest eea.coremetadata release has issues - refs #273093
 [avoinea]


## [6.0.11-9](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-9) - 2024-07-22T11:26:48Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-6 ~ 6.0.11-7 

##### eeacms/plone-backend:[6.0.11-7](https://github.com/eea/plone-backend/releases/tag/6.0.11-7)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.8 ~ 4.0

* Change: fix(upgrade-script): add try except for KeyError brain.getObjects()
 [ichim-david]
* Fix: Other organisations default value
 [iugin]

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 5.0 ~ 5.1

* Change: Release
 [avoinea]


## [6.0.11-8](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-8) - 2024-06-19T23:48:46Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-5 ~ 6.0.11-6 

##### eeacms/plone-backend:[6.0.11-6](https://github.com/eea/plone-backend/releases/tag/6.0.11-6)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.7 ~ 3.8

* Change: Release
 [avoinea]


## [6.0.11-7](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-7) - 2024-06-17T23:46:12Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-4 ~ 6.0.11-5 

##### eeacms/plone-backend:[6.0.11-5](https://github.com/eea/plone-backend/releases/tag/6.0.11-5)
###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.2.1.dev2 ~ 1.2.1.dev3

###### Internal

- Release pas.plugins.authomatic 1.2.1.dev3 - [alin - [`59314c5`](https://github.com/eea/plone-backend/commit/59314c5807663970ba9c4b8a1042930cd1f54196)]


## [6.0.11-6](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-6) - 2024-06-12T23:17:47Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-3 ~ 6.0.11-4 

##### eeacms/plone-backend:[6.0.11-4](https://github.com/eea/plone-backend/releases/tag/6.0.11-4)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 4.1 ~ 5.0

* Breaking: Requires `plone.volto >= 4.1.0`
* Change: Add upgrade step to add block_types index to the Plone catalog
 [avoinea - refs #271233]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 10.2 ~ 10.3

* Change: Release
  [claudiaifrim]


## [6.0.11-5](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-5) - 2024-06-04T00:02:32Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-2 ~ 6.0.11-3 

##### eeacms/plone-backend:[6.0.11-3](https://github.com/eea/plone-backend/releases/tag/6.0.11-3)
###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.2.1.dev1 ~ 1.2.1.dev2

###### Internal

- Release pas.plugins.authomatic==1.2.1.dev2 - [alin - [`25d3d04`](https://github.com/eea/plone-backend/commit/25d3d04621b34edf00c9157563c0b2f98ca4004b)]


## [6.0.11-4](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-4) - 2024-05-28T23:17:51Z

### Internal

- chore: Update dev environment to python3.11 / Plone 6.0.11 - [alin -  [`560e98f`](https://github.com/eea/eea-website-backend/commit/560e98ff6f7253d8b4e71749f90568943fef045a)]

## [6.0.11-3](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-3) - 2024-05-23T23:49:08Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.11-1 ~ 6.0.11-2 

##### eeacms/plone-backend:[6.0.11-2](https://github.com/eea/plone-backend/releases/tag/6.0.11-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 4.0 ~ 4.1

* Bug fix: Fix teaserGrid to gridBlock to transaction.commit every 100 items
 [avoinea - refs #265726]


## [6.0.11-2](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-2) - 2024-05-22T23:16:13Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 9.6 ~ 9.7

* Refactor: Remove "Consultation members emails" from Indicator schema
  [avoinea - refs #266991]


## [6.0.11-1](https://github.com/eea/eea-website-backend/releases/tag/6.0.11-1) - 2024-05-20T23:48:22Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-9 ~ 6.0.11-1 

##### eeacms/plone-backend:[6.0.11-1](https://github.com/eea/plone-backend/releases/tag/6.0.11-1)
###### Plone

###### Upgrade 6.0.10 ~ 6.0.11.1 


###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 3.5 ~ 4.0

* Feature: Migrate teaserGrid to gridBlock structure from Volto 17 core
 [avoinea - refs #265726]

###### [elastic-transport](https://pypi.org/project/elastic-transport/#changelog): 8.12.0 ~ 8.13.0

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.12.1 ~ 8.13.1

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.35.2 ~ 0.36.1

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.42.0 ~ 1.45.0

###### [yafowil.bootstrap](https://pypi.org/project/yafowil.bootstrap/#changelog): 2.0.0a1 ~ 2.0.0a2

###### Internal

- Release Plone 6.0.11.1 - [alin - [`88ea69a`](https://github.com/eea/plone-backend/commit/88ea69ad37771b69b9cd4ea97eb2cce88972a153)]

### Dependency updates

##### [eea.website.policy](https://github.com/eea/eea.website.policy/releases): 3.1 ~ 4.0

* Change: Upgrade step to Volto 17 teaserGrid to gridBlock
  [avoinea - refs #265726]


## [6.0.10-11](https://github.com/eea/eea-website-backend/releases/tag/6.0.10-11) - 2024-05-16T23:47:56Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-8 ~ 6.0.10-9 

##### eeacms/plone-backend:[6.0.10-9](https://github.com/eea/plone-backend/releases/tag/6.0.10-9)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 3.4 ~ 3.5

* Change: feat(serializer): added effective to the default_metadata_fields
 [ichim-david]


## [6.0.10-10](https://github.com/eea/eea-website-backend/releases/tag/6.0.10-10) - 2024-05-13T23:17:45Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 10.1 ~ 10.2

* Change: Release
  [claudiaifrim]


## [6.0.10-9](https://github.com/eea/eea-website-backend/releases/tag/6.0.10-9) - 2024-05-09T23:47:00Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-7 ~ 6.0.10-8 

##### eeacms/plone-backend:[6.0.10-8](https://github.com/eea/plone-backend/releases/tag/6.0.10-8)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 8.0 ~ 8.1

* Change: Develop
 [alecghica]


## [6.0.10-8](https://github.com/eea/eea-website-backend/releases/tag/6.0.10-8) - 2024-05-08T23:17:11Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 10.0 ~ 10.1

* Change: Release
  [claudiaifrim]


## [6.0.10-7](https://github.com/eea/eea-website-backend/releases/tag/6.0.10-7) - 2024-04-16T23:46:11Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-6 ~ 6.0.10-7 

##### eeacms/plone-backend:[6.0.10-7](https://github.com/eea/plone-backend/releases/tag/6.0.10-7)
###### Dependency updates

###### [eea.api.glossary](https://pypi.org/project/eea.api.glossary/#changelog): 1.1 ~ 1.2

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 9.5 ~ 9.6

* Refactor: Remove contact email metadata from Indicator content-type layout
  [avoinea - refs #268179]


## [6.0.10-6](https://github.com/eea/eea-website-backend/releases/tag/6.0.10-6) - 2024-04-09T23:47:54Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-5 ~ 6.0.10-6 

##### eeacms/plone-backend:[6.0.10-6](https://github.com/eea/plone-backend/releases/tag/6.0.10-6)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.6 ~ 3.7

* Change: updated Organizations taxonomy, added EMA.
 [alecghica refs #268171]


## [6.0.10-5](https://github.com/eea/eea-website-backend/releases/tag/6.0.10-5) - 2024-04-03T23:48:18Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-4 ~ 6.0.10-5 

##### eeacms/plone-backend:[6.0.10-5](https://github.com/eea/plone-backend/releases/tag/6.0.10-5)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.5 ~ 3.6

* Change: Develop
 [alecghica]

### Dependency updates

##### [eea.website.policy](https://github.com/eea/eea.website.policy/releases): 3.0 ~ 3.1

* Change: dummy release
  [alecghica]


## [6.0.10-3](https://github.com/eea/eea-website-backend/releases/tag/6.0.10-3) - 2024-03-26T00:46:48Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-2 ~ 6.0.10-3 

##### eeacms/plone-backend:[6.0.10-3](https://github.com/eea/plone-backend/releases/tag/6.0.10-3)
###### Dependency updates

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 2.5 ~ 2.6

* Change: updated profile for the "Biogeographical Regions" taxonomy
 [alecghica refs #265225]


## [6.0.10-2](https://github.com/eea/eea-website-backend/releases/tag/6.0.10-2) - 2024-03-18T14:34:12Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.10-1 ~ 6.0.10-2 

##### eeacms/plone-backend:[6.0.10-2](https://github.com/eea/plone-backend/releases/tag/6.0.10-2)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 7.0 ~ 8.0

* Refactor: Move Version overview related code to eea.api.controlpanel
 [avoinea - refs #264531]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 9.0 ~ 10.0




## [6.0.10-1](https://github.com/eea/eea-website-backend/releases/tag/6.0.10-1) - 2024-03-15T17:59:27Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.9-4 ~ 6.0.10-1 

##### eeacms/plone-backend:[6.0.10-1](https://github.com/eea/plone-backend/releases/tag/6.0.10-1)
###### Plone

###### Upgrade 6.0.9 ~ 6.0.10 

* Plone [6.0.10](https://plone.org/download/releases/6.0.10)

###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.10 ~ 1.12

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.5.0 ~ 2.6.1

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.12.0 ~ 8.12.1

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.35.1 ~ 0.35.2

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.40.1 ~ 1.42.0

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 5.0.0a1 ~ 5.0.0a2

###### Internal

- Release 6.0.10 - [alin - [`c410bf6`](https://github.com/eea/plone-backend/commit/c410bf63cbbda3b021dfa63ade3e5a1574852c80)]

### Internal

- Add eea.api.controlpanel to sources.ini - [alin -  [`e2606f0`](https://github.com/eea/eea-website-backend/commit/e2606f0eecaed3d222a55428f471715a6b0cab50)]
- chore: Upgrade development env to Plone 6.0.10 - [alin -  [`bd001b7`](https://github.com/eea/eea-website-backend/commit/bd001b7f3f7681966791060a0927107e52d5546d)]

## [6.0.9-5](https://github.com/eea/eea-website-backend/releases/tag/6.0.9-5) - 2024-03-06T00:44:59Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.9-2 ~ 6.0.9-3 

##### eeacms/plone-backend:[6.0.9-3](https://github.com/eea/plone-backend/releases/tag/6.0.9-3)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.4 ~ 3.5

* Feature: Expose rights field as metadata
 [dobri1408 - refs #159551]


## [6.0.9-4](https://github.com/eea/eea-website-backend/releases/tag/6.0.9-4) - 2024-03-05T00:16:29Z

### Internal

- docs: Update python requirements - [alin -  [`e76b2fc`](https://github.com/eea/eea-website-backend/commit/e76b2fcaebbf6a8297fa7d46767e831c613e673b)]

## [6.0.9-3](https://github.com/eea/eea-website-backend/releases/tag/6.0.9-3) - 2024-02-29T00:45:04Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.9-1 ~ 6.0.9-2 

##### eeacms/plone-backend:[6.0.9-2](https://github.com/eea/plone-backend/releases/tag/6.0.9-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 3.1 ~ 3.2

* Change: Release
 [nileshgulia1]


## [6.0.9-2](https://github.com/eea/eea-website-backend/releases/tag/6.0.9-2) - 2024-02-09T00:15:53Z

### Internal

- chore: Update develop Makefile to Plone 6.0.9 - [alin -  [`5b74543`](https://github.com/eea/eea-website-backend/commit/5b74543f4280bb5224ab0bcec9e0538fb5761f9d)]

## [6.0.9-1](https://github.com/eea/eea-website-backend/releases/tag/6.0.9-1) - 2024-02-06T16:50:13Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.7-4 ~ 6.0.9-1 

##### eeacms/plone-backend:[6.0.9-1](https://github.com/eea/plone-backend/releases/tag/6.0.9-1)
###### Plone

###### Upgrade 6.0.7 ~ 6.0.9 

* Plone [6.0.9](https://plone.org/download/releases/6.0.9)
* Plone [6.0.8](https://plone.org/download/releases/6.0.8)

###### Dependency updates

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.4.2 ~ 2.5.0

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.33.3 ~ 0.35.1

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 3.0.0 ~ 3.0.3

###### [python-ldap](https://pypi.org/project/python-ldap/#changelog): 3.4.3 ~ 3.4.4

###### [python-memcached](https://pypi.org/project/python-memcached/#changelog): 1.59 ~ 1.62

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.32.0 ~ 1.40.1

###### [vine](https://pypi.org/project/vine/#changelog): 5.0.0 ~ 5.1.0

###### Downgrades 

###### [PyYAML](https://pypi.org/project/PyYAML/#changelog): 6.0 ~ 6.0.1

###### New packages

###### [elastic-transport](https://pypi.org/project/elastic-transport/#changelog): 8.12.0

###### [elasticsearch](https://pypi.org/project/elasticsearch/#changelog): 8.12.0

###### Removed packages

###### [Babel](https://pypi.org/project/Babel/#changelog): 2.12.1

###### [Mako](https://pypi.org/project/Mako/#changelog): 1.2.4

###### [MarkupSafe](https://pypi.org/project/MarkupSafe/#changelog): 2.1.3

###### [PySocks](https://pypi.org/project/PySocks/#changelog): 1.7.1

###### [annotated-types](https://pypi.org/project/annotated-types/#changelog): 0.6.0

###### [backports.cached-property](https://pypi.org/project/backports.cached-property/#changelog): 1.0.2

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 41.0.3

###### [defusedxml](https://pypi.org/project/defusedxml/#changelog): 0.7.1

###### [exceptiongroup](https://pypi.org/project/exceptiongroup/#changelog): 1.1.2

###### [furl](https://pypi.org/project/furl/#changelog): 2.1.3

###### [grpcio](https://pypi.org/project/grpcio/#changelog): 1.54.2

###### [grpcio-tools](https://pypi.org/project/grpcio-tools/#changelog): 1.54.2

###### [h11](https://pypi.org/project/h11/#changelog): 0.14.0

###### [oic](https://pypi.org/project/oic/#changelog): 1.6.1

###### [orderedmultidict](https://pypi.org/project/orderedmultidict/#changelog): 1.0.1

###### [outcome](https://pypi.org/project/outcome/#changelog): 1.2.0

###### [overrides](https://pypi.org/project/overrides/#changelog): 7.3.1

###### [plone.app.robotframework](https://pypi.org/project/plone.app.robotframework/#changelog): 2.1.0

###### [plone.app.testing](https://pypi.org/project/plone.app.testing/#changelog): 7.0.1

###### [plone.testing](https://pypi.org/project/plone.testing/#changelog): 8.0.4

###### [protobuf](https://pypi.org/project/protobuf/#changelog): 4.23.1

###### [pycryptodomex](https://pypi.org/project/pycryptodomex/#changelog): 3.19.0

###### [pydantic](https://pypi.org/project/pydantic/#changelog): 2.10.1

###### [pydantic-core](https://pypi.org/project/pydantic-core/#changelog): 2.10.1

###### [pydantic-settings](https://pypi.org/project/pydantic-settings/#changelog): 2.0.3

###### [pyjwkest](https://pypi.org/project/pyjwkest/#changelog): 1.4.2

###### [python-dotenv](https://pypi.org/project/python-dotenv/#changelog): 1.0.0

###### [robotframework](https://pypi.org/project/robotframework/#changelog): 1.0.0

###### [robotframework-assertion-engine](https://pypi.org/project/robotframework-assertion-engine/#changelog): 1.0.0

###### [robotframework-browser](https://pypi.org/project/robotframework-browser/#changelog): 16.2.0

###### [robotframework-pythonlibcore](https://pypi.org/project/robotframework-pythonlibcore/#changelog): 4.1.2

###### [robotframework-selenium2library](https://pypi.org/project/robotframework-selenium2library/#changelog): 3.0.0

###### [robotframework-seleniumlibrary](https://pypi.org/project/robotframework-seleniumlibrary/#changelog): 6.1.0

###### [robotframework-seleniumtestability](https://pypi.org/project/robotframework-seleniumtestability/#changelog): 2.1.0

###### [robotsuite](https://pypi.org/project/robotsuite/#changelog): 2.3.2

###### [selenium](https://pypi.org/project/selenium/#changelog): 4.9.1

###### [sniffio](https://pypi.org/project/sniffio/#changelog): 1.3.0

###### [sortedcontainers](https://pypi.org/project/sortedcontainers/#changelog): 2.4.0

###### [trio](https://pypi.org/project/trio/#changelog): 0.10.3

###### [trio-websocket](https://pypi.org/project/trio-websocket/#changelog): 0.10.3

###### [typing-extensions](https://pypi.org/project/typing-extensions/#changelog): 4.7.1

###### [wrapt](https://pypi.org/project/wrapt/#changelog): 1.15.0

###### [wsproto](https://pypi.org/project/wsproto/#changelog): 1.2.0

###### [zope.testrunner](https://pypi.org/project/zope.testrunner/#changelog): 6.1

###### Internal

- feat: Upgrade to Plone Backend 6.0.9 - [Alin Voinea - [`a7a6cbc`](https://github.com/eea/plone-backend/commit/a7a6cbca1e90eeaa3860e50969adb807471d2a80)]
- test: Upgrade to postgres 12 - [Alin Voinea - [`364302d`](https://github.com/eea/plone-backend/commit/364302d9542fe0eb23abb01e5330552a32272483)]


## [6.0.7-17](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-17) - 2024-01-24T00:47:14Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.7-3 ~ 6.0.7-4 

##### eeacms/plone-backend:[6.0.7-4](https://github.com/eea/plone-backend/releases/tag/6.0.7-4)
###### Dependency updates

###### New packages

###### [eea.api.glossary](https://pypi.org/project/eea.api.glossary/#changelog): 1.1

###### Internal

- Added eea.api.glossary - [Claudia Ifrim - [`caa6d6e`](https://github.com/eea/plone-backend/commit/caa6d6e16ee4d2a6c687b1701b5a647d5caad7f9)]


## [6.0.7-16](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-16) - 2024-01-18T16:37:01Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 8.5 ~ 9.0

* Change: feat: improve plotlychart visualization serialization
  [razvanMiu]


## [6.0.7-15](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-15) - 2024-01-18T00:15:40Z

### Internal

- chore: Add make pull - [Alin Voinea -  [`847cd87`](https://github.com/eea/eea-website-backend/commit/847cd8793522db94dd42089fd60b474392a2a054)]

## [6.0.7-14](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-14) - 2024-01-11T00:15:28Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 8.4 ~ 8.5

* Change: fix: don't break visualizations if selected content is not a viz
  [razvanMiu]


## [6.0.7-13](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-13) - 2024-01-10T00:44:16Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.7-2 ~ 6.0.7-3 

##### eeacms/plone-backend:[6.0.7-3](https://github.com/eea/plone-backend/releases/tag/6.0.7-3)
###### Dependency updates

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.1.2 ~ 1.2.0

###### Internal

- Update pas.plugins.authomatic to version 1.2.0

refs #258877 - [Alexandru Ghica - [`8d345f1`](https://github.com/eea/plone-backend/commit/8d345f190267e4b74ff8d750c0e08115723d4981)]


## [6.0.7-12](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-12) - 2023-12-15T12:29:21Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 8.3 ~ 8.4

* Bug fix: Add upgrade step to fix plotly with BOM character ﻿
  [avoinea - refs #262155]


## [6.0.7-11](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-11) - 2023-12-14T00:17:27Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 9.4 ~ 9.5

* Feature: Custom add permissions for IMS Indicator content-type
  [avoinea - refs #259400]


## [6.0.7-10](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-10) - 2023-12-09T00:16:34Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 8.2 ~ 8.3

* Change: fix - default values
  [claudiaifrim]


## [6.0.7-9](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-9) - 2023-12-08T00:17:04Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 8.1 ~ 8.2

* Feature: Add custom add permissions for EEA-Viz content-types
  [avoinea - refs #257682]


## [6.0.7-8](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-8) - 2023-11-25T00:17:48Z

### Dependency updates

##### [eea.api.dataconnector](https://pypi.org/project/eea.api.dataconnector/#changelog): 8.0 ~ 8.1


## [6.0.7-7](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-7) - 2023-11-24T00:16:26Z

### Dependency updates

##### [eea.api.dataconnector](https://pypi.org/project/eea.api.dataconnector/#changelog): 7.0 ~ 8.0


## [6.0.7-6](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-6) - 2023-11-18T00:15:10Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 6.3 ~ 7.0

* Change: feat: serialize embed_visualization and new embed_map
  [razvanMiu]


## [6.0.7-5](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-5) - 2023-11-09T00:16:19Z

### Internal

- fix: Development environment on Mac - [Alin Voinea -  [`259b9aa`](https://github.com/eea/eea-website-backend/commit/259b9aa6034799017dbf504992b3de95c619b6d1)]

## [6.0.7-4](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-4) - 2023-11-02T00:23:05Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 6.2 ~ 6.3

* Change: 257682 toolbar
  [razvanMiu]


## [6.0.7-3](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-3) - 2023-10-31T00:16:23Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 9.3 ~ 9.4

* Feature: Custom Indicator @indexers for data_provenance and temportal_coverage
  [dobri1408 - refs #258077]


## [6.0.7-2](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-2) - 2023-10-19T23:42:45Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.7-1 ~ 6.0.7-2 

##### eeacms/plone-backend:[6.0.7-2](https://github.com/eea/plone-backend/releases/tag/6.0.7-2)
###### Internal

- fix: Fix zope form mem limit also on dev environment - [Alin Voinea - [`580ba42`](https://github.com/eea/plone-backend/commit/580ba423f13365e76ef3907f216d124c2479d8b9)]

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 9.2 ~ 9.3

* Bug fix: Properly reindex effective date when a new version of an indicator is published
  [avoinea - refs #259296]

### Internal

- chore: Increase form-memory-limit to 250M also on dev environment - [Alin Voinea -  [`9b6f420`](https://github.com/eea/eea-website-backend/commit/9b6f420ef08a0b86e7c61a8c025cfdb4a82334f4)]

## [6.0.7-1](https://github.com/eea/eea-website-backend/releases/tag/6.0.7-1) - 2023-10-18T23:55:57Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.6-6 ~ 6.0.7-1 

##### eeacms/plone-backend:[6.0.7-1](https://github.com/eea/plone-backend/releases/tag/6.0.7-1)
###### Plone

###### Upgrade 6.0.6 ~ 6.0.7 

* Plone [6.0.7](https://plone.org/download/releases/6.0.7)

###### Dependency updates

###### [MarkupSafe](https://pypi.org/project/MarkupSafe/#changelog): 2.1.2 ~ 2.1.3

###### [annotated-types](https://pypi.org/project/annotated-types/#changelog): 0.5.0 ~ 0.6.0

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.10rc2 ~ 1.10

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 41.0.1 ~ 41.0.3

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 6.2 ~ 7.0

* Breaking: Remove pas.plugin.oidc dependency
 [avoinea - refs #258877]

###### [exceptiongroup](https://pypi.org/project/exceptiongroup/#changelog): 1.1.1 ~ 1.1.2

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 2.0.2 ~ 3.0.0

###### [pas.plugins.ldap](https://pypi.org/project/pas.plugins.ldap/#changelog): 1.8.3.dev2 ~ 1.8.3.dev3

###### [plone.app.robotframework](https://pypi.org/project/plone.app.robotframework/#changelog): 2.0.1 ~ 2.1.0

###### [plone.testing](https://pypi.org/project/plone.testing/#changelog): 8.0.3 ~ 8.0.4

###### [pycryptodomex](https://pypi.org/project/pycryptodomex/#changelog): 3.18.0 ~ 3.19.0

###### [pydantic-core](https://pypi.org/project/pydantic-core/#changelog): 0.25.0 ~ 2.10.1

###### [pydantic-settings](https://pypi.org/project/pydantic-settings/#changelog): 1.99 ~ 2.0.3

###### [robotsuite](https://pypi.org/project/robotsuite/#changelog): 2.3.1 ~ 2.3.2

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.29.2 ~ 1.32.0

###### [typing-extensions](https://pypi.org/project/typing-extensions/#changelog): 4.5.0 ~ 4.7.1

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 4.0.0a6.dev1 ~ 5.0.0a1

###### [zope.testrunner](https://pypi.org/project/zope.testrunner/#changelog): 6.0 ~ 6.1

###### New packages

###### [backports.cached-property](https://pypi.org/project/backports.cached-property/#changelog): 1.0.2

###### [grpcio](https://pypi.org/project/grpcio/#changelog): 1.54.2

###### [grpcio-tools](https://pypi.org/project/grpcio-tools/#changelog): 1.54.2

###### [overrides](https://pypi.org/project/overrides/#changelog): 7.3.1

###### [protobuf](https://pypi.org/project/protobuf/#changelog): 4.23.1

###### [robotframework-assertion-engine](https://pypi.org/project/robotframework-assertion-engine/#changelog): 1.0.0

###### [robotframework-browser](https://pypi.org/project/robotframework-browser/#changelog): 16.2.0

###### [yafowil.bootstrap](https://pypi.org/project/yafowil.bootstrap/#changelog): 2.0.0a1

###### Removed packages

###### [async-generator](https://pypi.org/project/async-generator/#changelog): 1.10

###### [pas.plugins.oidc](https://pypi.org/project/pas.plugins.oidc/#changelog): 1.4

###### Internal

- Release collective.exportimport 1.10 - [Alin Voinea - [`11743ff`](https://github.com/eea/plone-backend/commit/11743ff0bc34a53f4b43617e64b67cbfcf88cac8)]
- Release plone/plone-backend 6.0.7 - [Alin Voinea - [`bc56ed7`](https://github.com/eea/plone-backend/commit/bc56ed75564a56dbde3b8da03e9863f658f858ea)]
- Release yafowil.plone 5.0.0a1 - [Alin Voinea - [`f7033ac`](https://github.com/eea/plone-backend/commit/f7033ac9af30ff9f033f5595d930c5cc8cb63715)]
- Release pas.plugins.ldap 1.8.3.dev3 - [Alin Voinea - [`b0149d2`](https://github.com/eea/plone-backend/commit/b0149d267e39041435d30dedfd1172d6df8e95a3)]
- fix: Increase default ZOPE form mem limit from 4MB to 250MB - [Alin Voinea - [`f694b9d`](https://github.com/eea/plone-backend/commit/f694b9db4cddf15da3a3e24585e2d47656ba36dd)]
- fix: Increase default ZOPE form mem limit from 4MB to 250MB - [Alin Voinea - [`203e449`](https://github.com/eea/plone-backend/commit/203e44923f5b13954aa86269e7dd37e46f8f3f32)]

### Dependency updates

##### [Products.CMFEditions](https://pypi.org/project/Products.CMFEditions/#changelog): 4.0.2rc1 ~ 4.0.2

### Internal

- Release Products.CMFEditions 4.0.2 - refs #253799 - [Alin Voinea -  [`89e0ab6`](https://github.com/eea/eea-website-backend/commit/89e0ab617e169c1470ba72804c41672e23733b15)]
- Remove pas.plugins.oidc - [Alin Voinea -  [`570194b`](https://github.com/eea/eea-website-backend/commit/570194b3d885880da7a6eeec2c7b96a1c6ef7add)]
- Add pas.plugins.ldap to dev source.ini - [Alin Voinea -  [`38fc8d9`](https://github.com/eea/eea-website-backend/commit/38fc8d9929438e2be9126d00ba42fa44df91bda1)]

## [6.0.6-13](https://github.com/eea/eea-website-backend/releases/tag/6.0.6-13) - 2023-10-16T23:57:55Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.6-5 ~ 6.0.6-6 

##### eeacms/plone-backend:[6.0.6-6](https://github.com/eea/plone-backend/releases/tag/6.0.6-6)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.2 ~ 3.4

* Fix: Fix data_provenance indexer
 [avoinea - refs #258077]

* Change: Release
 [avoinea]


## [6.0.6-12](https://github.com/eea/eea-website-backend/releases/tag/6.0.6-12) - 2023-10-06T23:22:24Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 6.1 ~ 6.2

* Change: elasticconnectors support second level aggregations
  [andreiggr]


## [6.0.6-11](https://github.com/eea/eea-website-backend/releases/tag/6.0.6-11) - 2023-09-28T23:36:48Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 6.0 ~ 6.1

* Change: Make figure note available for embed blocks
  [andreiggr]


## [6.0.6-10](https://github.com/eea/eea-website-backend/releases/tag/6.0.6-10) - 2023-09-27T23:39:33Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 5.3 ~ 6.0

* Change: Add Figure Note behavior
  [andreiggr refs #257682]


## [6.0.6-9](https://github.com/eea/eea-website-backend/releases/tag/6.0.6-9) - 2023-09-20T23:30:31Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 5.2 ~ 5.3

* Change: Add ElasticConnector CT
  [andreiggr]

Pre-release with the elastic connector


## [6.0.6-8](https://github.com/eea/eea-website-backend/releases/tag/6.0.6-8) - 2023-09-06T23:32:06Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 9.1 ~ 9.2

* Feature: Add custom Content Rule action for creating new indicator version
  [avoinea - refs #257513]


## [6.0.6-7](https://github.com/eea/eea-website-backend/releases/tag/6.0.6-7) - 2023-09-01T12:02:09Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 9.0 ~ 9.1

* Change: Bug fix: Enable / Disable Discussion Content Rule [avoinea - refs #256563]
  [avoinea]


## [6.0.6-6](https://github.com/eea/eea-website-backend/releases/tag/6.0.6-6) - 2023-09-01T00:06:45Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.6-4 ~ 6.0.6-5 

##### eeacms/plone-backend:[6.0.6-5](https://github.com/eea/plone-backend/releases/tag/6.0.6-5)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 3.0 ~ 3.1

* Change: Feature: Add content rule to unset publication date when private [dobri1408 - refs #147278]
 [avoinea]

### Dependency updates

#### New packages

##### [eea.stringinterp](https://github.com/eea/eea.stringinterp): 1.1

### Internal

- chore: Upgrade dev environment to Plone 6.0.6 - [Alin Voinea -  [`0e13e66`](https://github.com/eea/eea-website-backend/commit/0e13e66edbcf4f860cac5a34a2abd837cf51ef12)]
- Release eea.stringinterp 1.1 - refs #256563 - [Alin Voinea -  [`8905434`](https://github.com/eea/eea-website-backend/commit/8905434854e980c6ccdd7b7f2f2446b2b0668e9e)]

## [6.0.6-5](https://github.com/eea/eea-website-backend/releases/tag/6.0.6-5) - 2023-08-31T00:12:49Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.6-3 ~ 6.0.6-4 

##### eeacms/plone-backend:[6.0.6-4](https://github.com/eea/plone-backend/releases/tag/6.0.6-4)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 2.3 ~ 3.0

* Feature: Add image_scales to catalog and update list of scales to registry
 [nileshgulia1 - refs #254889]


## [6.0.6-4](https://github.com/eea/eea-website-backend/releases/tag/6.0.6-4) - 2023-08-26T00:06:23Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.6-2 ~ 6.0.6-3 

##### eeacms/plone-backend:[6.0.6-3](https://github.com/eea/plone-backend/releases/tag/6.0.6-3)
###### Dependency updates

###### [pas.plugins.ldap](https://pypi.org/project/pas.plugins.ldap/#changelog): 1.8.3.dev0 ~ 1.8.3.dev2

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 4.0.0a6.dev0 ~ 4.0.0a6.dev1

###### Internal

- Update pas.plugins.ldap and yafowil.plone (wheel compatibility) - [Valentin Dumitru - [`23ca720`](https://github.com/eea/plone-backend/commit/23ca7208be04e1121e9459b172086ccc376b2093)]
- Update pas.plugins.ldap version - [Valentin Dumitru - [`24f14f7`](https://github.com/eea/plone-backend/commit/24f14f713e22eb47e94a7ef7e627a85d825ce8b0)]


## [6.0.6-3](https://github.com/eea/eea-website-backend/releases/tag/6.0.6-3) - 2023-08-19T00:04:08Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.6-1 ~ 6.0.6-2 

##### eeacms/plone-backend:[6.0.6-2](https://github.com/eea/plone-backend/releases/tag/6.0.6-2)
###### Internal

- chore: Fix sources.ini pushurl - [valentinab25 - [`7a3a4e6`](https://github.com/eea/plone-backend/commit/7a3a4e60c0e4799d1678f417665db9d5aee963c8)]


## [6.0.6-2](https://github.com/eea/eea-website-backend/releases/tag/6.0.6-2) - 2023-08-17T23:29:59Z

### Internal

- feat: IMS migration fix links and data_provenance organisations - refs #256556 - [Alin Voinea -  [`b51912f`](https://github.com/eea/eea-website-backend/commit/b51912f303e523d4fae7b3def997b06c6fbe7dce)]

## [6.0.6-1](https://github.com/eea/eea-website-backend/releases/tag/6.0.6-1) - 2023-08-16T23:28:47Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.5-9 ~ 6.0.6-1 

##### eeacms/plone-backend:[6.0.6-1](https://github.com/eea/plone-backend/releases/tag/6.0.6-1)
###### Plone

###### Upgrade 6.0.5 ~ 6.0.6 

* Plone [6.0.6](https://plone.org/download/releases/6.0.6)

###### Dependency updates

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 40.0.2 ~ 41.0.1

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.3.0 ~ 2.4.2

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.2.0.post0 ~ 3.2.3

###### [oic](https://pypi.org/project/oic/#changelog): 1.6.0 ~ 1.6.1

###### [pas.plugins.ldap](https://pypi.org/project/pas.plugins.ldap/#changelog): 1.8.2 ~ 1.8.3.dev0

###### [robotframework-seleniumlibrary](https://pypi.org/project/robotframework-seleniumlibrary/#changelog): 6.0.0 ~ 6.1.0

###### [selenium](https://pypi.org/project/selenium/#changelog): 4.9.0 ~ 4.9.1

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.24.0 ~ 1.29.2

###### [trio-websocket](https://pypi.org/project/trio-websocket/#changelog): 0.10.2 ~ 0.10.3

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 4.0.0a5 ~ 4.0.0a6.dev0

###### [zope.testrunner](https://pypi.org/project/zope.testrunner/#changelog): 5.6 ~ 6.0

###### New packages

###### [Authomatic](https://pypi.org/project/Authomatic/#changelog): 1.2.1

###### [annotated-types](https://pypi.org/project/annotated-types/#changelog): 0.5.0

###### [pas.plugins.authomatic](https://pypi.org/project/pas.plugins.authomatic/#changelog): 1.1.2

###### [plone.synchronize](https://pypi.org/project/plone.synchronize/#changelog): 1.0.4

###### [pydantic-core](https://pypi.org/project/pydantic-core/#changelog): 0.25.0

###### [pydantic-settings](https://pypi.org/project/pydantic-settings/#changelog): 1.99

###### [python-dotenv](https://pypi.org/project/python-dotenv/#changelog): 1.0.0

###### Internal

- pas.plugins.ldap 1.8.3-eea2, yafowil.plone 4.0.0a6-eea1 - [Valentin Dumitru - [`9313aff`](https://github.com/eea/plone-backend/commit/9313affeb166aed130a597fcc7613446fc46ba36)]
- Added pas.plugins.authomatic, refs #156821 - [Alexandru Ghica - [`7d98e8f`](https://github.com/eea/plone-backend/commit/7d98e8f7ff5c936f6cd2e007e156fc479b5c93bb)]
- Revert changes that made Jenkins crash, refs #256518 - [Alexandru Ghica - [`941aa8e`](https://github.com/eea/plone-backend/commit/941aa8ef298b45e2491ac143c654587758e7b4aa)]
- release of yafowil.plone-4.0.0a6.dev0 - [valentinab25 - [`b26c57c`](https://github.com/eea/plone-backend/commit/b26c57c87a11b1df3fa79634570a8d2e08988129)]
- release of pas.plugins.ldap-1.8.3.dev0 - [valentinab25 - [`a9d8333`](https://github.com/eea/plone-backend/commit/a9d83334558f8c21cda5a4172c9cf83e2929a721)]
- Upgrade to Plone 6.0.6, refs #256518 - [Alexandru Ghica - [`6db2f9a`](https://github.com/eea/plone-backend/commit/6db2f9af0e142397fd57496c44635e0ec1bc8d9b)]
- Update cryptography version

refs #256518 - [Alexandru Ghica - [`ccb658d`](https://github.com/eea/plone-backend/commit/ccb658d25a757b416e6eef7bd583fbbab3b3613b)]
- feat: Update pins to Plone 6.0.6 - [Alin Voinea - [`3b3ed87`](https://github.com/eea/plone-backend/commit/3b3ed879b0831ee4bad49ae95e83723a11902ed3)]

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 7.2 ~ 9.0

* Refactor: Migrate Data provenance to EEA Core metadata internal structure and widget
  [avoinea - refs #256379]

* Refactor: Remove institutional_mandate
  [avoinea - refs #256516]
* Bug fix: Description maxChars, required
  [avoinea - refs #253800]
* Refactor: Cleanup ShortName behavior already in Plone 5+
  [avoinea - refs #145772]

### Internal

- chore: IMS migration script fix landing page id conflict - [Alin Voinea -  [`e4a553c`](https://github.com/eea/eea-website-backend/commit/e4a553cbb231f1ce08ff75f41e47be9b72cc5e8e)]
- chore: IMS migrate - remove institutional_mandate field - refs #256516 - [Alin Voinea -  [`7cbb13f`](https://github.com/eea/eea-website-backend/commit/7cbb13f304e3195e3c0c104b034f2b424363b555)]
- chore: IMS migration script - fix listing blocks in landing page accordion - refs #145772 - [Alin Voinea -  [`da9796b`](https://github.com/eea/eea-website-backend/commit/da9796b03a27ed357b13dfbfae5f4a1c3a5a1a94)]
- Fix version id of new IMS versions - refs #253799 - [Alin Voinea -  [`8f9ed63`](https://github.com/eea/eea-website-backend/commit/8f9ed637884b4ae723ee658a55f01d1bd5459c8a)]
- chore: IMS Migration script - data_provenance - refs #256379 - [Alin Voinea -  [`5f3f59f`](https://github.com/eea/eea-website-backend/commit/5f3f59f3d7a813dd5c067e40063bfcd1121ba640)]

## [6.0.5-15](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-15) - 2023-08-02T23:22:27Z

### Internal

- Migrate taxonomy_themes to EEA Core metadata topics field - refs #256153 - [Alin Voinea -  [`793bf17`](https://github.com/eea/eea-website-backend/commit/793bf17c91afdb8424caf7d051f160d3c1d5dd9f)]

## [6.0.5-14](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-14) - 2023-08-01T23:22:21Z

### Internal

- chore: Update Makefile relstorage cmd - [Alin Voinea -  [`3ee3d1e`](https://github.com/eea/eea-website-backend/commit/3ee3d1ece5d3076af70895d07a4d511d994ea6ce)]

## [6.0.5-13](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-13) - 2023-07-31T23:58:30Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.5-8 ~ 6.0.5-9 

##### eeacms/plone-backend:[6.0.5-9](https://github.com/eea/plone-backend/releases/tag/6.0.5-9)
###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.10rc1 ~ 1.10rc2

###### Internal

- Release collective.exportimport==1.10.rc2 - [Alin Voinea - [`18301c5`](https://github.com/eea/plone-backend/commit/18301c553f9915e7d1920b21e513429540db519d)]
- Container access log: WARN - [Alin Voinea - [`4438caf`](https://github.com/eea/plone-backend/commit/4438caf0bf5d4de89b44b5875817fae5c57d4ee2)]

### Dependency updates

#### New packages

##### [Products.CMFEditions](https://pypi.org/project/Products.CMFEditions/#changelog): 4.0.2rc1

### Internal

- Fix Products.CMFEditions with collective.exportimport - refs #256121 - [Alin Voinea -  [`af86660`](https://github.com/eea/eea-website-backend/commit/af866602c594053009870d34feeccef97568cb71)]
- ims_migration script: Hide some title block fields - refs #253800 - [Alin Voinea -  [`4e8ee7c`](https://github.com/eea/eea-website-backend/commit/4e8ee7c43832693ff067a6ce5c95e8845d2d902c)]
- Accesslog level WARN; More IMS output.json fixes - [Alin Voinea -  [`efc4817`](https://github.com/eea/eea-website-backend/commit/efc4817987540db04d5e10cd8b71acb4d8a8fa93)]
- Fix sources.ini pushurl - [Alin Voinea -  [`b81aa5c`](https://github.com/eea/eea-website-backend/commit/b81aa5c1903837f1f3c8a70a384fc4be5835b976)]

## [6.0.5-12](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-12) - 2023-07-31T13:23:44Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.5-7 ~ 6.0.5-8 

##### eeacms/plone-backend:[6.0.5-8](https://github.com/eea/plone-backend/releases/tag/6.0.5-8)
###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.9 ~ 1.10rc1

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 2.2 ~ 2.3

* Docs: Update sonarqube tags
 [valipod]

###### Internal

- Release collective.exportimport 1.10rc1 - [Alin Voinea - [`c439fad`](https://github.com/eea/plone-backend/commit/c439fade62d3f594e608bade0b0275936c3f02bf)]
- Document collective.exportimport custom version pin - [Alin Voinea - [`4551df0`](https://github.com/eea/plone-backend/commit/4551df012e92557100d70e86201ad930969c6014)]

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 7.0 ~ 7.1

* Bug fix: Fix accordion block allowed blocks
  [avoinea - refs #145772]
* Bug fix: dedupe data sources and IMandate basis of urls 
  [nileshgulia1 - refs #255438]

### Internal

- Add collective.taxonomy and collective.exportimport to develop sources.ini - [Alin Voinea -  [`6701f2e`](https://github.com/eea/eea-website-backend/commit/6701f2e855ed7c4242e07ea7a1a1ed0fb8b01623)]
- Add relstorage local development environment - [Alin Voinea -  [`2a8d2b5`](https://github.com/eea/eea-website-backend/commit/2a8d2b53fccbc9dc590b3e1a9aab79c57ff21770)]
- Add script to prepare IMSv4 output json for Plone 6 import - refs #253800 - [Alin Voinea -  [`34fb935`](https://github.com/eea/eea-website-backend/commit/34fb9359190fb2741a6f803d28af63a46b92076d)]

## [6.0.5-11](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-11) - 2023-07-25T23:24:04Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 6.2 ~ 7.0

* Refactor: Drop Python2 / Plone 4 support
  [avoinea - refs #253802]


## [6.0.5-10](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-10) - 2023-07-24T23:30:05Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 5.1 ~ 5.2

* Change: Tableau endpoint
  [andreiggr]


## [6.0.5-9](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-9) - 2023-07-21T23:58:03Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.5-6 ~ 6.0.5-7 

##### eeacms/plone-backend:[6.0.5-7](https://github.com/eea/plone-backend/releases/tag/6.0.5-7)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.1 ~ 3.2

* Bug fix: Object is of wrong type
 [nileshgulia1 - refs #254921]


## [6.0.5-8](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-8) - 2023-06-16T23:20:56Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 5.0 ~ 5.1

* Change: feat: include data_provenance with map viz data
  [razvanMiu]


## [6.0.5-7](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-7) - 2023-06-13T23:20:43Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 4.6 ~ 5.0

* Change: refact: change field name for tableau visualization
  [razvanMiu]


## [6.0.5-6](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-6) - 2023-06-12T23:56:28Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.5-5 ~ 6.0.5-6 

##### eeacms/plone-backend:[6.0.5-6](https://github.com/eea/plone-backend/releases/tag/6.0.5-6)
###### Dependency updates

###### [eea.graylogger](https://pypi.org/project/eea.graylogger/#changelog): 2.3 ~ 2.4


## [6.0.5-5](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-5) - 2023-06-09T00:03:15Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.5-4 ~ 6.0.5-5 

##### eeacms/plone-backend:[6.0.5-5](https://github.com/eea/plone-backend/releases/tag/6.0.5-5)
###### Internal

- Add cache ENV variables. - [Petchesi-Iulian - [`fa3dac8`](https://github.com/eea/plone-backend/commit/fa3dac81855acc486b473e6e12b406733ab1666b)]
- Change zodb cache size to 250k - [Petchesi-Iulian - [`fc2808f`](https://github.com/eea/plone-backend/commit/fc2808f9076c1027c1ecbdafed042ed6663b194c)]

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 6.1 ~ 6.2

* Change: Avoid duplicate urls by removing api substring
  [iulianpetchesi - refs #157787]


## [6.0.5-4](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-4) - 2023-06-07T23:23:19Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.5-3 ~ 6.0.5-4 

##### eeacms/plone-backend:[6.0.5-4](https://github.com/eea/plone-backend/releases/tag/6.0.5-4)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 6.1 ~ 6.2

* Change: View comments permission only for authenticated
 [dobri1408 - refs #251360]

###### Internal

- Add container access/event log handlers. - [Petchesi-Iulian - [`4b7a55d`](https://github.com/eea/plone-backend/commit/4b7a55d465e319201b8cba5a9e5bc73a36ce602c)]


## [6.0.5-3](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-3) - 2023-06-01T17:37:26Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.5-2 ~ 6.0.5-3 

##### eeacms/plone-backend:[6.0.5-3](https://github.com/eea/plone-backend/releases/tag/6.0.5-3)
###### Dependency updates

###### [collective.taxonomy](https://pypi.org/project/collective.taxonomy/#changelog): 3.0.1 ~ 3.1

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 6.0 ~ 6.1

* Bug fix: Hide Footer Login action if user is logged-in
 [avoinea - refs #253198]

###### Internal

- refactor: upgrade collective.taxonomy, remove eea.api.taxonomy - refs #145360 - [Nilesh - [`1cb0dca`](https://github.com/eea/plone-backend/commit/1cb0dcaa15630dba712ee93c6a414e9568d20347)]
- refactor: upgrade collective.taxonomy, remove eea.api.taxonomy - refs #145360 - [Nilesh - [`344e581`](https://github.com/eea/plone-backend/commit/344e581b4e7877b7257a0cd52af35e352c2378f5)]

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 5.0 ~ 6.1

* Change: Update Indicator Fixed layout to prepare for Plone 6 migration
  [avoinea - refs #145772]

* Feature: Plone 6 support
  [avoinea - refs #145772]

##### [eea.website.policy](https://github.com/eea/eea.website.policy/releases): 2.0 ~ 3.0

* Change: Persist EEA WWW GenericSetup profile
  [avoinea - refs #145772]
* Feature: Add dependencies: 
  eea.progress.editing, eea.api.dataconnector, collective.volto.subsites
  [avoinea - refs #145772]

### Internal

- Add eea.progress.editing - refs #151690 - [Alin Voinea -  [`c71c2fc`](https://github.com/eea/eea-website-backend/commit/c71c2fc3d46372db8befcb69dc66c4a8df80344e)]

## [6.0.5-2](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-2) - 2023-05-31T23:57:25Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.5-1 ~ 6.0.5-2 

##### eeacms/plone-backend:[6.0.5-2](https://github.com/eea/plone-backend/releases/tag/6.0.5-2)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 5.0 ~ 6.0

### Internal

- Upgrade dev env to Plone 6.0.5 - [Alin Voinea -  [`c23220b`](https://github.com/eea/eea-website-backend/commit/c23220b2b39b7b4365f02ff37b8e32bce472f03a)]
- Remove eea.api.taxonomy - [Alin Voinea -  [`c6ced0f`](https://github.com/eea/eea-website-backend/commit/c6ced0fe015d60ddcb1f8e435336e5420c454a18)]

## [6.0.5-1](https://github.com/eea/eea-website-backend/releases/tag/6.0.5-1) - 2023-05-30T23:56:27Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.4-1 ~ 6.0.5-1 

##### eeacms/plone-backend:[6.0.5-1](https://github.com/eea/plone-backend/releases/tag/6.0.5-1)
###### Plone

###### Upgrade 6.0.3 ~ 6.0.5 

* Plone [6.0.5](https://plone.org/download/releases/6.0.5)
* Plone [6.0.4](https://plone.org/download/releases/6.0.4)

###### Dependency updates

###### [Babel](https://pypi.org/project/Babel/#changelog): 2.11.0 ~ 2.12.1

###### [selenium](https://pypi.org/project/selenium/#changelog): 4.8.3 ~ 4.9.0

###### [z3c.jbot](https://pypi.org/project/z3c.jbot/#changelog): 1.1.1 ~ 2.0

###### Internal

- Add eea.graylogger to backend. - [Petchesi-Iulian - [`fd47022`](https://github.com/eea/plone-backend/commit/fd470228aafe9489ace7dd84987c6c95d8d3336c)]
- Add eea.graylogger to requirements. - [Petchesi-Iulian - [`f02f65d`](https://github.com/eea/plone-backend/commit/f02f65d14def573d6adc33d953d869bc4cabee87)]
- Pin eea.graylogger version - [Petchesi-Iulian - [`84eec4a`](https://github.com/eea/plone-backend/commit/84eec4a7c9ea6f6fe1789c54cb4ddf93ba36afc5)]
- Use latest eea.graylogger version. - [Petchesi-Iulian - [`0f14c1c`](https://github.com/eea/plone-backend/commit/0f14c1c8cac15b4b9eb25a06b3813ee5b6fd0ce5)]
- Merge branch 'master' of https://github.com/eea/plone-backend into plone6_249331 - [Petchesi-Iulian - [`d10245a`](https://github.com/eea/plone-backend/commit/d10245ae67a64d1a437dcd0e64730a60a8434fb6)]
- Use latest grapy version. - [Petchesi-Iulian - [`15356ed`](https://github.com/eea/plone-backend/commit/15356edbefc3e4119ad46f0574a94dcaf4ee82d2)]
- Use latest grapy version. - [Petchesi-Iulian - [`21620c1`](https://github.com/eea/plone-backend/commit/21620c1d5efb780f9a528d0e6f4184ec594cf378)]
- Use latest grapy version. - [Petchesi-Iulian - [`662ec27`](https://github.com/eea/plone-backend/commit/662ec27ed60b986f6daf9474259537b281f13c9b)]
- Use grapy 3.2.0 - [Petchesi-Iulian - [`3dc4006`](https://github.com/eea/plone-backend/commit/3dc400613facb058e2296f6f5bc60278fd518489)]
- Add amqp to requirements. - [Petchesi-Iulian - [`03e9d6c`](https://github.com/eea/plone-backend/commit/03e9d6c056544938bef083c99d049bf30d0b8a69)]
- Merge branch 'master' into plone6_249331 - [Alin Voinea - [`bb0fa66`](https://github.com/eea/plone-backend/commit/bb0fa660eac0cffe84297cbd7fd737512b765111)]
- Merge branch 'master' into plone6_249331 - [Alin Voinea - [`c5281cd`](https://github.com/eea/plone-backend/commit/c5281cd6e7493464bc2d811c0cf98e798c39f014)]
- Merge branch 'master' into plone6_249331 - [alin - [`82a4acb`](https://github.com/eea/plone-backend/commit/82a4acb0ca824ebb81d62f5ea5bf4f8ebac52bfb)]
- Upgrade to Plone 6.0.5 - [alin - [`e958a77`](https://github.com/eea/plone-backend/commit/e958a77d5fb005f558abc61f9b546ef997152f29)]
- Merge branch 'plone6_249331' - [alin - [`dcbe7bb`](https://github.com/eea/plone-backend/commit/dcbe7bb12e3b3bb33c8b0acb30c100b8c917c720)]


## [6.0.4-1](https://github.com/eea/eea-website-backend/releases/tag/6.0.4-1) - 2023-05-25T23:58:27Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.3-8 ~ 6.0.4-1 

##### eeacms/plone-backend:[6.0.4-1](https://github.com/eea/plone-backend/releases/tag/6.0.4-1)
###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.8 ~ 1.9

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 39.0.2 ~ 40.0.2

###### [eea.sentry](https://github.com/eea/eea.sentry/releases): 2.4 ~ 3.0

* Refactor: Drop eea.cache dependency in favor of plone.memoize
 [avoinea]

###### [oic](https://pypi.org/project/oic/#changelog): 1.5.0 ~ 1.6.0

###### [plone.app.testing](https://pypi.org/project/plone.app.testing/#changelog): 7.0.0 ~ 7.0.1

###### [pycryptodomex](https://pypi.org/project/pycryptodomex/#changelog): 3.17 ~ 3.18.0

###### [robotframework-pythonlibcore](https://pypi.org/project/robotframework-pythonlibcore/#changelog): 4.0.0 ~ 4.1.2

###### [robotframework-seleniumtestability](https://pypi.org/project/robotframework-seleniumtestability/#changelog): 2.0.0 ~ 2.1.0

###### [selenium](https://pypi.org/project/selenium/#changelog): 4.7.2 ~ 4.8.3

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.18.0 ~ 1.24.0

###### [trio-websocket](https://pypi.org/project/trio-websocket/#changelog): 0.10.0 ~ 0.10.2

###### Internal

- refactor: Remove eea.cache dependency - refs #251471 - [Petchesi Iulian - [`920b16b`](https://github.com/eea/plone-backend/commit/920b16b796ef848b6fedcd08c941455719f72831)]
- Upgrade to Plone 6.0.4 - [Alin Voinea - [`c8e33be`](https://github.com/eea/plone-backend/commit/c8e33befa490b9da6ca6ff6b55aa1853fddca4e7)]
- add bise-backend branch plone-6 - [valentinab25 - [`424200c`](https://github.com/eea/plone-backend/commit/424200cdf44264acf22f76f7a8ed03b37ac3c77c)]
- Add ZEO missing dependency - [alin - [`e1fefba`](https://github.com/eea/plone-backend/commit/e1fefba8375f6408fcf082224ba5449b811bd1b8)]
- feat: Use eea.graylogger in backend - refs #249331 - [Petchesi Iulian - [`602c412`](https://github.com/eea/plone-backend/commit/602c41285d7f325a409c198c54c218dc034c3e1e)]


## [6.0.3-14](https://github.com/eea/eea-website-backend/releases/tag/6.0.3-14) - 2023-05-23T13:48:03Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.3-7 ~ 6.0.3-8 

##### eeacms/plone-backend:[6.0.3-8](https://github.com/eea/plone-backend/releases/tag/6.0.3-8)
###### Internal

- add dependent dockerfiles - [valentinab25 - [`c1392ed`](https://github.com/eea/plone-backend/commit/c1392edcbf60e2b15b8d3cd0c32a38fc85afe520)]


## [6.0.3-13](https://github.com/eea/eea-website-backend/releases/tag/6.0.3-13) - 2023-05-18T10:38:45Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 4.5 ~ 4.6

* Bug: updated schema definition with default value
  [alecghica refs #252894]


## [6.0.3-12](https://github.com/eea/eea-website-backend/releases/tag/6.0.3-12) - 2023-05-17T23:21:53Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 4.4 ~ 4.5

* Bug: updated schema definition
  [alecghica refs #252894]


## [6.0.3-11](https://github.com/eea/eea-website-backend/releases/tag/6.0.3-11) - 2023-05-09T23:21:59Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 4.3 ~ 4.4

* Change: add eea core metadata to visualization response
  [razvanMiu]

### Internal

- Add eea.progress.editing to devel environment - refs #145772 - [Alin Voinea -  [`497b61c`](https://github.com/eea/eea-website-backend/commit/497b61c23af86e023769248d02878a012cbf91f2)]
- Add status command to dev environment - Makefile - [Alin Voinea -  [`8dbcfaa`](https://github.com/eea/eea-website-backend/commit/8dbcfaacab29281371e8335e5a613c4eee20c98c)]
- Fix Makefile status command help text - [Alin Voinea -  [`770d704`](https://github.com/eea/eea-website-backend/commit/770d704a3205115b147c6a169670995919694994)]

## [6.0.3-10](https://github.com/eea/eea-website-backend/releases/tag/6.0.3-10) - 2023-05-05T16:56:25Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.3-6 ~ 6.0.3-7 

##### eeacms/plone-backend:[6.0.3-7](https://github.com/eea/plone-backend/releases/tag/6.0.3-7)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 4.7 ~ 5.0

* Task: Remove eea.cache dependency from eea.kitkat
 [iulianpetchesi refs #251471]


## [6.0.3-9](https://github.com/eea/eea-website-backend/releases/tag/6.0.3-9) - 2023-04-26T23:56:32Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.3-5 ~ 6.0.3-6 

##### eeacms/plone-backend:[6.0.3-6](https://github.com/eea/plone-backend/releases/tag/6.0.3-6)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 3.0 ~ 3.1

* Change: Develop refs #250426
 [alecghica]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 4.2 ~ 4.3

* Fix: fixed profile import for the File content type
  [alecghica refs #250426]


## [6.0.3-7](https://github.com/eea/eea-website-backend/releases/tag/6.0.3-7) - 2023-04-25T23:22:38Z

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 4.1 ~ 4.2

* Change: Develop
  [andreiggr]


## [6.0.3-6](https://github.com/eea/eea-website-backend/releases/tag/6.0.3-6) - 2023-04-19T23:55:39Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.3-3 ~ 6.0.3-4 

##### eeacms/plone-backend:[6.0.3-4](https://github.com/eea/plone-backend/releases/tag/6.0.3-4)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 2.1 ~ 2.2

* Bug fix: restore IVoltoSettings interface
 [alecghica refs #250564]

### Dependency updates

##### [eea.api.dataconnector](https://github.com/eea/eea.api.dataconnector/releases): 4.0 ~ 4.1

* Change: Use SQLServer parser for queries
  [iulianpetchesi #250426]


## [6.0.3-5](https://github.com/eea/eea-website-backend/releases/tag/6.0.3-5) - 2023-04-13T16:43:37Z

### Internal

- Add eea.api.dataconnector to requirements - [Petchesi Iulian -  [`31510e0`](https://github.com/eea/eea-website-backend/commit/31510e0d56b2653910823732ea15c7ecbe348251)]

## [6.0.3-4](https://github.com/eea/eea-website-backend/releases/tag/6.0.3-4) - 2023-04-13T12:04:54Z

### Internal

- added eea.api.dataconnector, refs #250426 - [Alexandru Ghica -  [`3e0116a`](https://github.com/eea/eea-website-backend/commit/3e0116a1431ddbe73437becfda2185a22d8b849c)]
- fixed dependecies, refs #250426 - [Alexandru Ghica -  [`375d14e`](https://github.com/eea/eea-website-backend/commit/375d14e1dc3a68b18c749668e8badf2a45de0ef2)]
- fix dependencies, refs #250426 - [Alexandru Ghica -  [`d5a456f`](https://github.com/eea/eea-website-backend/commit/d5a456f322eb724eb41cf115110db2e9be6277e0)]
- updated versions, refs #250426 - [Alexandru Ghica -  [`2974390`](https://github.com/eea/eea-website-backend/commit/29743901ed1cc0524c370fddcff767f9e8bd0080)]
- pin dependencies, refs #250426 - [Alexandru Ghica -  [`039ffab`](https://github.com/eea/eea-website-backend/commit/039ffabde40803aecf9fdfcf6206d1bf0beb6359)]
- Add mo-sql-parsing pins + related packages - [Petchesi-Iulian -  [`2625837`](https://github.com/eea/eea-website-backend/commit/2625837e40d724b4983a1d1f934ade7870a19e28)]
- Change Requirements. - [Petchesi-Iulian -  [`0aa5b5c`](https://github.com/eea/eea-website-backend/commit/0aa5b5c4e836aa72f19b3115dbe07e7fabd2923c)]
- Cleanup - [Petchesi-Iulian -  [`be8bf6b`](https://github.com/eea/eea-website-backend/commit/be8bf6bbeec44336972a338ee2f7388878edf62b)]
- Use latest eea.api.dataconnector. - [Petchesi-Iulian -  [`46b9f39`](https://github.com/eea/eea-website-backend/commit/46b9f39341a132f20098b513e803b10b20cc5cf8)]

## [6.0.3-3](https://github.com/eea/eea-website-backend/releases/tag/6.0.3-3) - 2023-04-11T13:28:45Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.3-2 ~ 6.0.3-3 

##### eeacms/plone-backend:[6.0.3-3](https://github.com/eea/plone-backend/releases/tag/6.0.3-3)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 2.0 ~ 2.1

* Bug fix: RestAPI fix DateTime timezone for ICoreMetadata fields serializer/deserializer
 [avoinea refs #250368]

### Internal

- chore(CI/CD): Auto-upgrade staging on rancherdev - [valentinab25 -  [`ec745d7`](https://github.com/eea/eea-website-backend/commit/ec745d7b6c2d8e9fc5c7f79b403926c805cf4bdd)]

## [6.0.3-2](https://github.com/eea/eea-website-backend/releases/tag/6.0.3-2) - 2023-04-11T09:41:37Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.3-1 ~ 6.0.3-2 

##### eeacms/plone-backend:[6.0.3-2](https://github.com/eea/plone-backend/releases/tag/6.0.3-2)
###### Dependency updates

###### [eea.volto.policy](https://github.com/eea/eea.volto.policy/releases): 1.7 ~ 2.0

* Bug fix: RestAPI fix DateTime timezone for publication fields serializer/deserializer
 [avoinea refs #250368]
* Cleanup: Drop Python2/Plone4 support
 [avoinea refs #250368]

### Internal

- test(Jenkins): Update tests to Plone 6.0.3 - [Alin Voinea -  [`fe30ada`](https://github.com/eea/eea-website-backend/commit/fe30ada91beb21016b48294a2e8cea6b7d188659)]

## [6.0.3-1](https://github.com/eea/eea-website-backend/releases/tag/6.0.3-1) - 2023-04-01T01:32:55Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.2-2 ~ 6.0.3-1 

##### eeacms/plone-backend:[6.0.3-1](https://github.com/eea/plone-backend/releases/tag/6.0.3-1)
###### Plone

###### Upgrade 6.0.2 ~ 6.0.3 

* Plone [6.0.3](https://plone.org/download/releases/6.0.3)

###### Dependency updates

###### [MarkupSafe](https://pypi.org/project/MarkupSafe/#changelog): 2.1.1 ~ 2.1.2

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 38.0.4 ~ 39.0.2

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.17.0 ~ 1.18.0

###### [trio-websocket](https://pypi.org/project/trio-websocket/#changelog): 0.9.2 ~ 0.10.0

###### [typing-extensions](https://pypi.org/project/typing-extensions/#changelog): 4.4.0 ~ 4.5.0

###### [wrapt](https://pypi.org/project/wrapt/#changelog): 1.14.1 ~ 1.15.0

###### Internal

- Release Plone 6.0.3 - [Alin Voinea - [`7ce519d`](https://github.com/eea/plone-backend/commit/7ce519dda6f4e144032fc336fa494e456955e582)]

### Internal

- Update devel to Plone 6.0.3 - [Alin Voinea -  [`a09a95f`](https://github.com/eea/eea-website-backend/commit/a09a95f9cdd280d2d6ee84282daee3f302a90bd7)]

## [6.0.2-2](https://github.com/eea/eea-website-backend/releases/tag/6.0.2-2) - 2023-03-29T08:28:17Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.2-1 ~ 6.0.2-2 

##### eeacms/plone-backend:[6.0.2-2](https://github.com/eea/plone-backend/releases/tag/6.0.2-2)
###### Internal

- Add missing MEMCACHE_SERVER env - [Alin Voinea - [`960fde2`](https://github.com/eea/plone-backend/commit/960fde29fab7abef4d0f40ed8df5586ce2cfc4b2)]

### Internal

- Add update sonarqube tags for backend - [valentinab25 -  [`d315897`](https://github.com/eea/eea-website-backend/commit/d3158972dfa73e0880a67e40944e93133a202c9c)]
- Update develop to Plone 6.0.2 - [Alin Voinea -  [`51b2bf7`](https://github.com/eea/eea-website-backend/commit/51b2bf75a99ae690d16ad4c4d471bd082ba9dc2a)]
- test(Jenkins): Fix Jenkinsfile - [Alin Voinea -  [`afac10e`](https://github.com/eea/eea-website-backend/commit/afac10e409bff176ddc198f737bd08bb050db98b)]

## [6.0.2-1](https://github.com/eea/eea-website-backend/releases/tag/6.0.2-1) - 2023-03-23T18:09:47Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.1-1 ~ 6.0.2-1 

##### eeacms/plone-backend:[6.0.2-1](https://github.com/eea/plone-backend/releases/tag/6.0.2-1)
###### Plone

###### Upgrade 6.0.1 ~ 6.0.2 

* Plone [6.0.2](https://plone.org/download/releases/6.0.2)

###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 2.5 ~ 3.0

* Change: Register indexes in portal_catalog and add indexer for temporal _coverage index
 [razvanMiu]

###### [plone.app.robotframework](https://pypi.org/project/plone.app.robotframework/#changelog): 2.0.0 ~ 2.0.1

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.15.0 ~ 1.17.0

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 4.0.0a5.dev0 ~ 4.0.0a5

###### Internal

- Release 6.0.2 (#1)

* Release plone/plone-backend 6.0.2

* Use pylibmc instead of python-memcached

* test(Jenkins): Build no-cache

* Add entrypoint and command - [Alin Voinea - [`ccac832`](https://github.com/eea/plone-backend/commit/ccac832f2eb89fb654a1d1104ae92bf003c35a6f)]

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 4.9 ~ 5.0

* Change: Cleanup head_of_group_email in favor of taxonomy_hog_users
  [avoinea]


## [6.0.1-2](https://github.com/eea/eea-website-backend/releases/tag/6.0.1-2) - 2023-02-21T00:18:13Z

### Internal

- Upgrade dev to Plone 6.0.1 - [Alin Voinea -  [`9d97340`](https://github.com/eea/eea-website-backend/commit/9d9734082bcfde00422084270b9c62b83f337685)]

## [6.0.1-1](https://github.com/eea/eea-website-backend/releases/tag/6.0.1-1) - 2023-02-17T18:27:39Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-39 ~ 6.0.1-1 

##### eeacms/plone-backend:[6.0.1-1](https://github.com/eea/plone-backend/releases/tag/6.0.1-1)
###### Plone

###### Upgrade 6.0.0 ~ 6.0.1 

* Plone [6.0.1](https://plone.org/download/releases/6.0.1)

###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.6 ~ 1.7

###### [collective.taxonomy](https://pypi.org/project/collective.taxonomy/#changelog): 3.0.0 ~ 3.0.1

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 38.0.3 ~ 38.0.4

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.2.1 ~ 2.3.0

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.33.2 ~ 0.33.3

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 2.0.1 ~ 2.0.2

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.1.4 ~ 3.2.0.post0

###### [oic](https://pypi.org/project/oic/#changelog): 1.4.0 ~ 1.5.0

###### [pycryptodomex](https://pypi.org/project/pycryptodomex/#changelog): 3.16.0 ~ 3.17

###### [selenium](https://pypi.org/project/selenium/#changelog): 4.6.0 ~ 4.7.2

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.11.1 ~ 1.15.0

###### [zope.testrunner](https://pypi.org/project/zope.testrunner/#changelog): 5.5.1 ~ 5.6

###### Internal

- Release Plone 6.0.1 - [Alin Voinea - [`314362b`](https://github.com/eea/plone-backend/commit/314362bf18dd02a95a496b9b198d30875bbabd35)]


## [6.0.0-49](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-49) - 2023-01-31T12:52:38Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-38 ~ 6.0.0-39 

##### eeacms/plone-backend:[6.0.0-39](https://github.com/eea/plone-backend/releases/tag/6.0.0-39)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 4.6 ~ 4.7

* Task: Add endpoint in order to get the captcha key from registry
 [iulianpetchesi refs #157143]


## [6.0.0-48](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-48) - 2023-01-30T22:21:30Z

### Internal

- Remove faulty arbitrary user test - [Alin Voinea -  [`e8974e2`](https://github.com/eea/eea-website-backend/commit/e8974e2092fd37adb06c58eac665ded9aa239c9b)]

## [6.0.0-47](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-47) - 2023-01-30T22:01:28Z

### Internal

- Fix plone-site test - [Alin Voinea -  [`1bb3924`](https://github.com/eea/eea-website-backend/commit/1bb3924afb04fe74127ce9c90550b31544e9fbd7)]

## [6.0.0-46](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-46) - 2023-01-30T21:39:17Z

### Internal

- Fix tests - [Alin Voinea -  [`7455b64`](https://github.com/eea/eea-website-backend/commit/7455b64543ddce07dda593fd595d3f045c86c0a5)]

## [6.0.0-45](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-45) - 2023-01-30T20:33:32Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-37 ~ 6.0.0-38 

##### eeacms/plone-backend:[6.0.0-38](https://github.com/eea/plone-backend/releases/tag/6.0.0-38)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 4.4 ~ 4.6

* Change: Modify endpoint permission
 [iulianpetchesi refs #157143]

* Task: Return true/false for captcha post
 [iulianpetchesi refs #157143]


## [6.0.0-44](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-44) - 2023-01-28T00:52:43Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-36 ~ 6.0.0-37 

##### eeacms/plone-backend:[6.0.0-37](https://github.com/eea/plone-backend/releases/tag/6.0.0-37)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 4.3 ~ 4.4

* Task: Add missing IEeaKitkatLayer for captcha restapi
 [iulianpetchesi refs #157143]


## [6.0.0-43](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-43) - 2023-01-25T09:37:49Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-34 ~ 6.0.0-36 

##### eeacms/plone-backend:[6.0.0-36](https://github.com/eea/plone-backend/releases/tag/6.0.0-36)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 4.2 ~ 4.3

* Feature: Send captcha data as bytes, add @captchaverify endpoints
 [iulianpetchesi refs #157143]
##### eeacms/plone-backend:[6.0.0-35](https://github.com/eea/plone-backend/releases/tag/6.0.0-35)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 4.1 ~ 4.2

* Feature: Added friendlycaptcha settings + verify to be used with redmine
 helpdesk block
 [iulianpetchesi refs #157143]


## [6.0.0-42](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-42) - 2022-12-20T14:42:42Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-33 ~ 6.0.0-34 

##### eeacms/plone-backend:[6.0.0-34](https://github.com/eea/plone-backend/releases/tag/6.0.0-34)
###### Internal

- test(addons): Fix expected std out for addons test - [valentinab25 - [`8d9d6d3`](https://github.com/eea/plone-backend/commit/8d9d6d332299f58fd0aa50bf6fdb35c8d303eb82)]

### Internal

-  test(addons): Fix expected std out for addons test - [valentinab25 -  [`6bc427d`](https://github.com/eea/eea-website-backend/commit/6bc427d48221adad59416be26a6403ff700ce925)]

## [6.0.0-41](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-41) - 2022-12-19T15:26:23Z

### Internal

- docs: Add badges - [valentinab25 -  [`5126f15`](https://github.com/eea/eea-website-backend/commit/5126f1540eb35c8f0b76a360d34b6a7ad6ba32e3)]

## [6.0.0-40](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-40) - 2022-12-19T13:30:45Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-32 ~ 6.0.0-33 

##### eeacms/plone-backend:[6.0.0-33](https://github.com/eea/plone-backend/releases/tag/6.0.0-33)
###### Internal

- test(addons): Fix expected std out for addons test - [Alin Voinea - [`d15d782`](https://github.com/eea/plone-backend/commit/d15d782fd277239d4dbba8ace93d112f80b561b4)]

### Internal

-  test(addons): Fix expected std out for addons test - [valentinab25 -  [`38f0c0c`](https://github.com/eea/eea-website-backend/commit/38f0c0cf0ef94d590974dfb558f7af31f0a02488)]

## [6.0.0-39](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-39) - 2022-12-16T16:52:25Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-31 ~ 6.0.0-32 

##### eeacms/plone-backend:[6.0.0-32](https://github.com/eea/plone-backend/releases/tag/6.0.0-32)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 2.4 ~ 2.5

* Change: Distinct title for taxonomies to differentiate in search criteria
 [avoinea]


## [6.0.0-38](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-38) - 2022-12-16T00:56:26Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-30 ~ 6.0.0-31 

##### eeacms/plone-backend:[6.0.0-31](https://github.com/eea/plone-backend/releases/tag/6.0.0-31)
###### Dependency updates

###### [collective.taxonomy](https://pypi.org/project/collective.taxonomy/#changelog): 2.2.2 ~ 3.0.0

###### Internal

- Upgrade collective.taxonomy 3.0.0 - [Alin Voinea - [`da1e5e0`](https://github.com/eea/plone-backend/commit/da1e5e07b407c1943f02fbf1d30b9d28a45004b7)]


## [6.0.0-37](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-37) - 2022-12-13T11:03:35Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-29 ~ 6.0.0-30 

##### eeacms/plone-backend:[6.0.0-30](https://github.com/eea/plone-backend/releases/tag/6.0.0-30)
###### Plone

###### Upgrade 6.0.0b3 ~ 6.0.0 

* Plone [6.0.0](https://plone.org/download/releases/6.0.0)
* Plone [6.0.0rc2](https://plone.org/download/releases/6.0.0rc2)
* Plone [6.0.0rc1](https://plone.org/download/releases/6.0.0rc1)

###### Dependency updates

###### [Beaker](https://pypi.org/project/Beaker/#changelog): 1.11.0 ~ 1.12.0

###### [Mako](https://pypi.org/project/Mako/#changelog): 1.2.1 ~ 1.2.4

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.5 ~ 1.6

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 37.0.2 ~ 38.0.3

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.33.1 ~ 0.33.2

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 1.1.2 ~ 2.0.1

###### [node.ext.ldap](https://pypi.org/project/node.ext.ldap/#changelog): 1.0 ~ 1.2

###### [node.ext.ugm](https://pypi.org/project/node.ext.ugm/#changelog): 1.0 ~ 1.1

###### [pas.plugins.ldap](https://pypi.org/project/pas.plugins.ldap/#changelog): 1.8.1 ~ 1.8.2

###### [pycryptodomex](https://pypi.org/project/pycryptodomex/#changelog): 3.15.0 ~ 3.16.0

###### [python-ldap](https://pypi.org/project/python-ldap/#changelog): 3.4.0 ~ 3.4.3

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.9.0 ~ 1.11.1

###### [typing-extensions](https://pypi.org/project/typing-extensions/#changelog): 4.3.0 ~ 4.4.0

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 4.0.0a4.dev0 ~ 4.0.0a5.dev0

###### [yafowil.widget.array](https://pypi.org/project/yafowil.widget.array/#changelog): 1.6.1 ~ 1.7

###### [yafowil.yaml](https://pypi.org/project/yafowil.yaml/#changelog): 1.3.1 ~ 2.0

###### Internal

- Upgrade to Plone 6.0.0 final release - [Alin Voinea - [`c466c17`](https://github.com/eea/plone-backend/commit/c466c179232786c3d29a3f31f5bdb53c07c3f917)]

### Internal

- Upgrade to Plone 6.0.0 final release - [Alin Voinea -  [`aced63a`](https://github.com/eea/eea-website-backend/commit/aced63aa4e316ccd690403e87202ddd7b7a1e3f8)]

## [6.0.0-36](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-36) - 2022-12-13T00:55:30Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-28 ~ 6.0.0-29 

##### eeacms/plone-backend:[6.0.0-29](https://github.com/eea/plone-backend/releases/tag/6.0.0-29)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 2.3 ~ 2.4

* Change: Added upgrade step that enables behavior indexer for topics taxonomy
 [iulianpetchesi refs #157336]


## [6.0.0-35](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-35) - 2022-11-29T00:53:24Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-27 ~ 6.0.0-28 

##### eeacms/plone-backend:[6.0.0-28](https://github.com/eea/plone-backend/releases/tag/6.0.0-28)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 4.0 ~ 4.1

* Feature: Add contact_extra_actions: faqs and careers
 [avoinea refs #151856]


## [6.0.0-34](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-34) - 2022-11-19T00:46:20Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-26 ~ 6.0.0-27 

##### eeacms/plone-backend:[6.0.0-27](https://github.com/eea/plone-backend/releases/tag/6.0.0-27)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 3.1 ~ 4.0

* Feature: New category actions: footer, social, copyright and contact
 [avoinea refs #151856]


## [6.0.0-33](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-33) - 2022-11-18T00:52:26Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-25 ~ 6.0.0-26 

##### eeacms/plone-backend:[6.0.0-26](https://github.com/eea/plone-backend/releases/tag/6.0.0-26)
###### Dependency updates

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 2.4 ~ 2.5

* Change: Changed restapi encoding from ascii to latin-1 in order to better
 represent ascii characters
 [iulianpetchesi refs #153129]


## [6.0.0-32](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-32) - 2022-11-16T00:45:30Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-24 ~ 6.0.0-25 

##### eeacms/plone-backend:[6.0.0-25](https://github.com/eea/plone-backend/releases/tag/6.0.0-25)
###### Dependency updates

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 2.3 ~ 2.4

* Change: Restore old encoding for restapi
 [iulianpetchesi refs #153129]

### Internal

- Add collective.volto.subsites - [Tiberiu Ichim -  [`3641742`](https://github.com/eea/eea-website-backend/commit/36417423c394a111b0fcfd44d46b8e2deeade116)]
- Add subsites as dependency - [Tiberiu Ichim -  [`1156120`](https://github.com/eea/eea-website-backend/commit/1156120b19566bf677dbec4f00789a4d3b94f886)]
- More constraints - [Tiberiu Ichim -  [`6ee4644`](https://github.com/eea/eea-website-backend/commit/6ee46448f84ab02bebd3fcb867f566325a4b85d4)]

## [6.0.0-31](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-31) - 2022-11-15T00:47:04Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-23 ~ 6.0.0-24 

##### eeacms/plone-backend:[6.0.0-24](https://github.com/eea/plone-backend/releases/tag/6.0.0-24)
###### Dependency updates

###### [eea.geolocation](https://github.com/eea/eea.geolocation/releases): 2.1 ~ 2.3

* Change: Rename controlpanel id to avoid conflicts with plone.formwidget.geolocation
 [avoinea]

* Change: Changed restapi encoding from ascii to latin-1 in order to better
 represent ascii characters
 [iulianpetchesi refs #153129]

### Dependency updates

##### [eea.website.policy](https://github.com/eea/eea.website.policy/releases): 1.3 ~ 2.0

* Breaking: Remove TTW DX Layout marker interface - requires plone.restapi 8.32.0
  [avoinea - refs #151856]

### Internal

- Upgrade to plone.restapi 8.32.1 - [Alin Voinea -  [`0c86584`](https://github.com/eea/eea-website-backend/commit/0c8658448505f0fb60e11a0beeeb222aa55bfbbd)]

## [6.0.0-30](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-30) - 2022-10-26T23:42:59Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-22 ~ 6.0.0-23 

##### eeacms/plone-backend:[6.0.0-23](https://github.com/eea/plone-backend/releases/tag/6.0.0-23)
###### Plone

###### Upgrade 6.0.0b2 ~ 6.0.0b3 

* Plone [6.0.0b3](https://plone.org/download/releases/6.0.0b3)

###### Internal

- Release Plone 6.0.0b3 - [Alin Voinea - [`db4e37a`](https://github.com/eea/plone-backend/commit/db4e37a5324e4e62760762d11fa7375452fdecc3)]
- chore(constraints): Update dependencies pins - [Alin Voinea - [`9474bdf`](https://github.com/eea/plone-backend/commit/9474bdf8adec337236add7f69cd9e33d64186be4)]
- Revert "chore(constraints): Update dependencies pins"

This reverts commit 9474bdf8adec337236add7f69cd9e33d64186be4. - [Alin Voinea - [`a68b478`](https://github.com/eea/plone-backend/commit/a68b47849a2515989aa803e31feed4b21f4c3900)]

### Internal

- Upgrade dev to Plone 6.0.0b3 - python 3.10 - [Alin Voinea -  [`e6dd99f`](https://github.com/eea/eea-website-backend/commit/e6dd99fb3a0cdc99021ad9a7a46722b0acfca736)]
- chore(develop): Add clean command to Makefile - [Alin Voinea -  [`a2b65a6`](https://github.com/eea/eea-website-backend/commit/a2b65a68105b3bf10d8435ac4371206bd796c717)]

## [6.0.0-29](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-29) - 2022-10-21T23:54:09Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-21 ~ 6.0.0-22 

##### eeacms/plone-backend:[6.0.0-22](https://github.com/eea/plone-backend/releases/tag/6.0.0-22)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 2.2 ~ 2.3

* Change: Develop #155903
 [alecghica]


## [6.0.0-28](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-28) - 2022-10-07T23:59:02Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-20 ~ 6.0.0-21 

##### eeacms/plone-backend:[6.0.0-21](https://github.com/eea/plone-backend/releases/tag/6.0.0-21)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 2.1 ~ 2.2

* Change: Added the field rights back
 [dobri1408]


## [6.0.0-27](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-27) - 2022-10-06T10:50:22Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-19 ~ 6.0.0-20 

##### eeacms/plone-backend:[6.0.0-20](https://github.com/eea/plone-backend/releases/tag/6.0.0-20)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 2.0 ~ 2.1

* Change: Update topics taxonomy with new info + upgrade step
 [iulianpetchesi refs #154859]

###### Internal

- docs: Update changelog - [valentinab25 - [`0692eab`](https://github.com/eea/plone-backend/commit/0692eab5b00dc68ecf5fa0fd88bb89915a78362d)]
- docs: Fix release link - [valentinab25 - [`1e3833e`](https://github.com/eea/plone-backend/commit/1e3833e81999c2a59498926fe1c1d07dc46bbcc7)]
- docs: Fix format - [valentinab25 - [`8216dfc`](https://github.com/eea/plone-backend/commit/8216dfc28822715c8c0da918f1da0dbc36231b4c)]

### Internal

- docs: Remove taskman links - [valentinab25 -  [`a58d8f3`](https://github.com/eea/eea-website-backend/commit/a58d8f3e1f8c782751ebf302d3e49ad403dcbfd1)]

## [6.0.0-26](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-26) - 2022-10-03T23:33:22Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-18 ~ 6.0.0-19 

##### eeacms/plone-backend:[6.0.0-19](https://github.com/eea/plone-backend/releases/tag/6.0.0-19)
###### Dependency updates

###### [pas.plugins.oidc](https://github.com/eea/pas.plugins.oidc/releases): 1.3 ~ 1.4

- Change: Changed default values of some properties
 [iulianpetchesi]


## [6.0.0-25](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-25) - 2022-09-30T23:36:42Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-17 ~ 6.0.0-18 

##### eeacms/plone-backend:[6.0.0-18](https://github.com/eea/plone-backend/releases/tag/6.0.0-18)
###### Internal

- doc: Add changelog from releases - [valentinab25 - [`f01c596`](https://github.com/eea/plone-backend/commit/f01c596dbee4fc9990eb52cdc4fde1cd86b2f5cd)]

### Internal

- doc: Add Changelog - [valentinab25 -  [`12de3b8`](https://github.com/eea/eea-website-backend/commit/12de3b8727532c3dfea53c43a72485c1d3b2e9c2)]
- doc: Fix changelog format - [valentinab25 -  [`891021c`](https://github.com/eea/eea-website-backend/commit/891021cc3b6d975f9852876ddab60b97d8ea8d6b)]

## [6.0.0-24](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-24) - 2022-09-27T19:15:22Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-16 ~ 6.0.0-17 

##### eeacms/plone-backend:[6.0.0-17](https://github.com/eea/plone-backend/releases/tag/6.0.0-17)
###### Plone

###### Upgrade 6.0.0b1 ~ 6.0.0b2 

* Plone [6.0.0b2](https://plone.org/download/releases/6.0.0b2)

###### Dependency updates

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 36.0.2 ~ 37.0.2

###### [typing-extensions](https://pypi.org/project/typing-extensions/#changelog): 4.2.0 ~ 4.3.0

###### Internal

- feat(Plone): Upgrade to Plone 6.0.0b2 - refs #148213 - [Alin Voinea - [`9fcdb2b`](https://github.com/eea/plone-backend/commit/9fcdb2b17a41a551c686c3ca6e997831a9357bf7)]
- fix(Plone): Update dependencies pins - refs #148213 - [Alin Voinea - [`aa21fc2`](https://github.com/eea/plone-backend/commit/aa21fc2bca4129de47e79abc09635faeae922360)]
- Revert "fix(Plone): Update dependencies pins - refs #148213"

This reverts commit aa21fc2bca4129de47e79abc09635faeae922360. - [Alin Voinea - [`315ac56`](https://github.com/eea/plone-backend/commit/315ac56a9930dc6178b2ddc2307e1da760812f6a)]
- fix(Plone): Update pins - [Alin Voinea - [`c79a7d9`](https://github.com/eea/plone-backend/commit/c79a7d927a2b3a80c1377f6bf8879b99b043e99e)]

### Internal

- feat(Plone): Upgrade devel to Plone 6.0.0b2 - refs #148213 - [Alin Voinea -  [`15ede2c`](https://github.com/eea/eea-website-backend/commit/15ede2cf8492cdff8ebe3213adfbda6f77e96bc1)]

## [6.0.0-23](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-23) - 2022-09-21T23:44:36Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-15 ~ 6.0.0-16 

##### eeacms/plone-backend:[6.0.0-16](https://github.com/eea/plone-backend/releases/tag/6.0.0-16)
###### Dependency updates

###### [pas.plugins.oidc](https://github.com/eea/pas.plugins.oidc/releases): 1.2 ~ 1.3


## [6.0.0-22](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-22) - 2022-09-12T23:44:00Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-14 ~ 6.0.0-15 

##### eeacms/plone-backend:[6.0.0-15](https://github.com/eea/plone-backend/releases/tag/6.0.0-15)
###### Dependency updates

###### [pas.plugins.oidc](https://pypi.org/project/pas.plugins.oidc/#changelog): 1.1 ~ 1.2


## [6.0.0-21](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-21) - 2022-09-08T23:42:33Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-13 ~ 6.0.0-14 

##### eeacms/plone-backend:[6.0.0-14](https://github.com/eea/plone-backend/releases/tag/6.0.0-14)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 1.9 ~ 2.0

* Change: Fix constraint bug on env vars when empty string
 [iulianpetchesi refs #153089]


## [6.0.0-20](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-20) - 2022-09-05T15:59:36Z

### Dependency updates

##### [eea.website.policy](https://github.com/eea/eea.website.policy/releases): 1.2 ~ 1.3

* Change: fix(layout): TTW DX Layout marker interface - refs #153858
  [avoinea]


## [6.0.0-19](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-19) - 2022-09-01T23:27:23Z

### Internal

- Switch pas.plugins.oidc branch to develop - [Alin Voinea -  [`f1e506a`](https://github.com/eea/eea-website-backend/commit/f1e506abb6a1033e5d1fe2d62a3ba27a67b1432c)]

## [6.0.0-18](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-18) - 2022-08-30T23:35:44Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-12 ~ 6.0.0-13 

##### eeacms/plone-backend:[6.0.0-13](https://github.com/eea/plone-backend/releases/tag/6.0.0-13)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 1.8 ~ 1.9

* Change: Convert env vars to list from string
 [iulianpetchesi refs #153089]


## [6.0.0-17](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-17) - 2022-08-29T23:42:18Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-11 ~ 6.0.0-12 

##### eeacms/plone-backend:[6.0.0-12](https://github.com/eea/plone-backend/releases/tag/6.0.0-12)
###### Dependency updates

###### [eea.banner](https://github.com/eea/eea.banner/releases): 1.3 ~ 1.4

* Change: Changed how eea.banner gets STATIC/DYNAMIC env vars
 [iulianpetchesi #153089]

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 1.7 ~ 1.8

* Change: Enhanced the way env variables are retrieved and used
 [iulianpetchesi refs #153089]


## [6.0.0-16](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-16) - 2022-08-26T16:37:11Z

### Internal

- fix(permissions): Fix compiling .po files - [Alin Voinea -  [`e0a183f`](https://github.com/eea/eea-website-backend/commit/e0a183fe72d9c24366bbe2b37f48bb319c48b8fa)]

## [6.0.0-15](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-15) - 2022-08-25T23:31:43Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-10 ~ 6.0.0-11 

##### eeacms/plone-backend:[6.0.0-11](https://github.com/eea/plone-backend/releases/tag/6.0.0-11)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 3.0 ~ 3.1

* Feature: Add PATCH support for `@system` endpoint in order to be able to update frontend version
 [avoinea refs #153334]


## [6.0.0-14](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-14) - 2022-08-23T23:35:05Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-9 ~ 6.0.0-10 

##### eeacms/plone-backend:[6.0.0-10](https://github.com/eea/plone-backend/releases/tag/6.0.0-10)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 2.0 ~ 3.0

* Feature: Added backend/frontend version registry records + automatically update the version on zope startup
 [iulianpetchesi refs #153334]


## [6.0.0-13](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-13) - 2022-08-19T23:41:18Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-8 ~ 6.0.0-9 

##### eeacms/plone-backend:[6.0.0-9](https://github.com/eea/plone-backend/releases/tag/6.0.0-9)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 1.9 ~ 2.0

* Change: Release eea.coremetadata
 [nileshgulia1]


## [6.0.0-12](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-12) - 2022-08-18T23:42:08Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-7 ~ 6.0.0-8 

##### eeacms/plone-backend:[6.0.0-8](https://github.com/eea/plone-backend/releases/tag/6.0.0-8)
###### Dependency updates

###### [eea.coremetadata](https://github.com/eea/eea.coremetadata/releases): 1.6 ~ 1.7

* Change: Release
 [nileshgulia1]


## [6.0.0-11](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-11) - 2022-08-11T07:46:50Z

### Dependency updates

##### [eea.website.policy](https://github.com/eea/eea.website.policy/releases): 1.1 ~ 1.2

* Feature: Add blocks layout to Folder ctype [avoinea]
* Feature: Add homepage_inverse_view and homepage_view to LRF ctype [avoinea]


## [6.0.0-10](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-10) - 2022-08-09T23:25:38Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 4.8 ~ 4.9

* Feature: Update custom content-rule action to handle also ".1" versions while
  retracting and renaming old version of indicators
  [avoinea refs #153145]


## [6.0.0-9](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-9) - 2022-08-05T10:45:28Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-6 ~ 6.0.0-7 

##### eeacms/plone-backend:[6.0.0-7](https://github.com/eea/plone-backend/releases/tag/6.0.0-7)
###### Plone

###### Upgrade 6.0.0a6 ~ 6.0.0b1 

* Plone [6.0.0b1](https://plone.org/download/releases/6.0.0b1)

###### Dependency updates

###### [collective.taxonomy](https://pypi.org/project/collective.taxonomy/#changelog): 2.2.1 ~ 2.2.2

###### [Mako](https://pypi.org/project/Mako/#changelog): 1.2.0 ~ 1.2.1

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.6.0 ~ 1.9.0

###### [typing-extensions](https://pypi.org/project/typing-extensions/#changelog): 4.1.0 ~ 4.2.0

###### Downgrades 

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 37.0.2 ~ 36.0.2

###### New packages

###### [python-ldap](https://pypi.org/project/python-ldap/#changelog): 3.4.0

###### Internal

- Update to Plone 6.0.0b1 - [Alin Voinea - [`a15885f`](https://github.com/eea/plone-backend/commit/a15885f6028572d5aa12a4f2fdb59aacae16cefc)]
- Fix cryptography and python-ldap version pins - [Alin Voinea - [`c1cd9ee`](https://github.com/eea/plone-backend/commit/c1cd9eeec8c3863405359c54b99e96860b074eeb)]

### Dependency updates

##### [eea.website.policy](https://github.com/eea/eea.website.policy/releases): 1.0 ~ 1.1

* Feature: Persist demo-www profile and auto-install dependency profiles [avoinea]

### Internal

- Add release script to see release candidates - [Alin Voinea -  [`69dc0a5`](https://github.com/eea/eea-website-backend/commit/69dc0a5bf6a0901f80e6fe5acd8dac6890c99b7e)]
- Update makefile with release cmd - [Alin Voinea -  [`39baa50`](https://github.com/eea/eea-website-backend/commit/39baa5002249103a29ef233989a2f50e3ee83822)]
- Update to Plone 6.0.0b1 - [Alin Voinea -  [`4b3d6c9`](https://github.com/eea/eea-website-backend/commit/4b3d6c90f2153bfc12db44c7ea3a7d0ede773927)]
- Install collective.exportimport to devel env - [Alin Voinea -  [`3e7b10b`](https://github.com/eea/eea-website-backend/commit/3e7b10b2ce2a22a06d794a40d9caede5d20f65ab)]

## [6.0.0-8](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-8) - 2022-06-30T10:22:51Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-5 ~ 6.0.0-6 

##### eeacms/plone-backend:[6.0.0-6](https://github.com/eea/plone-backend/releases/tag/6.0.0-6)
###### Plone

###### Upgrade 6.0.0a3 ~ 6.0.0a6 

* Plone [6.0.0a6](https://plone.org/download/releases/6.0.0a6)
* Plone [6.0.0a5](https://plone.org/download/releases/6.0.0a5)
* Plone [6.0.0a4](https://plone.org/download/releases/6.0.0a4)

###### Dependency updates

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.4 ~ 1.5

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.2.0 ~ 2.2.1

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 1.8 ~ 1.9

* Change: add eea.coremetadata dependency
 [nileshgulia1]

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.33.0 ~ 0.33.1

###### [libvcs](https://pypi.org/project/libvcs/#changelog): 0.11.0 ~ 0.11.1

###### [mxdev](https://pypi.org/project/mxdev/#changelog): 2.0.0 ~ 2.1.0

###### [node.ext.ldap](https://pypi.org/project/node.ext.ldap/#changelog): 1.0rc2 ~ 1.0

###### [node.ext.ugm](https://pypi.org/project/node.ext.ugm/#changelog): 0.9.13 ~ 1.0

###### [odict](https://pypi.org/project/odict/#changelog): 1.8.0 ~ 1.9.0

###### [plumber](https://pypi.org/project/plumber/#changelog): 1.6 ~ 1.7

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.5.6 ~ 1.6.0

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 4.0.0a3 ~ 4.0.0a4.dev0

###### New packages

###### [Beaker](https://pypi.org/project/Beaker/#changelog): 1.11.0

###### [cryptography](https://pypi.org/project/cryptography/#changelog): 37.0.2

###### [defusedxml](https://pypi.org/project/defusedxml/#changelog): 0.7.1

###### [eea.coremetadata](https://pypi.org/project/eea.coremetadata/#changelog): 1.6

###### [Mako](https://pypi.org/project/Mako/#changelog): 1.2.0

###### [MarkupSafe](https://pypi.org/project/MarkupSafe/#changelog): 2.1.1

###### [oic](https://pypi.org/project/oic/#changelog): 1.4.0

###### [pycryptodomex](https://pypi.org/project/pycryptodomex/#changelog): 3.15.0

###### [pyjwkest](https://pypi.org/project/pyjwkest/#changelog): 1.4.2

###### [typing-extensions](https://pypi.org/project/typing-extensions/#changelog): 4.1.0

###### [z3c.jbot](https://pypi.org/project/z3c.jbot/#changelog): 1.1.1

###### Internal

- Release Plone 6.0.0a4 - [Alin Voinea - [`4c20ea1`](https://github.com/eea/plone-backend/commit/4c20ea1ad0095c9d88de3fdaf8351e6358604a3a)]
- Release eea.coremetadata 1.6 - [Alin Voinea - [`e6cfdbe`](https://github.com/eea/plone-backend/commit/e6cfdbe0dd3709a68ffb53facb47e03df64f3ef1)]
- Release mxdev 2.1.0, collective.exportimport 1.5 - [Alin Voinea - [`0cc9ec9`](https://github.com/eea/plone-backend/commit/0cc9ec9e589e16226d2d16e5d7f7834630cb9e6c)]
- Fix eea.coremetadata version pin - [Alin Voinea - [`df9fb34`](https://github.com/eea/plone-backend/commit/df9fb34a30b3dc951a4362d879e761f16bd8d287)]
- Release libvcs 0.11.1 - [Alin Voinea - [`8d13db7`](https://github.com/eea/plone-backend/commit/8d13db70c52850ef2803f346c5304b85cb1b780f)]
- Release Plone 6.0.0a6 - [Alin Voinea - [`15dae37`](https://github.com/eea/plone-backend/commit/15dae37e06ea2ebc4e80ddab4959458df8897d71)]

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 4.7 ~ 4.8

* Bug fix: Backport plone.restapi JSON Summary Serializer in order to include more metadata
  [avoinea refs #144768]

### Internal

- Upgrade to Plone 6.0.0a4 - [Alin Voinea -  [`49b433d`](https://github.com/eea/eea-website-backend/commit/49b433d13cc840da3fbc7d1f1eb0b74b4fc5594e)]
- Add eea.coremetadata to source.ini - [Alin Voinea -  [`62b54e6`](https://github.com/eea/eea-website-backend/commit/62b54e6aff7eee4017517eabe189806ad343b435)]

## [6.0.0-7](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-7) - 2022-03-25T00:41:42Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-4 ~ 6.0.0-5 

##### eeacms/plone-backend:[6.0.0-5](https://github.com/eea/plone-backend/releases/tag/6.0.0-5)
###### Dependency updates

###### [collective.taxonomy](https://pypi.org/project/collective.taxonomy/#changelog): 2.2.0 ~ 2.2.1

###### Internal

- Update constraints.txt - [Alexandru Ghica - [`5d6a899`](https://github.com/eea/plone-backend/commit/5d6a899bf9f508aff37f3ddd2fef8e297c3446c6)]


## [6.0.0-6](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-6) - 2022-03-23T00:43:15Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-3 ~ 6.0.0-4 

##### eeacms/plone-backend:[6.0.0-4](https://github.com/eea/plone-backend/releases/tag/6.0.0-4)
###### Dependency updates

###### [eea.kitkat](https://github.com/eea/eea.kitkat/releases): 1.7 ~ 1.8

* Feature: added pas.plugins.oidc as dependency
 [alecghica refs #137187]


## [6.0.0-5](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-5) - 2022-03-18T17:01:44Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-2 ~ 6.0.0-3 

##### eeacms/plone-backend:[6.0.0-3](https://github.com/eea/plone-backend/releases/tag/6.0.0-3)
###### Dependency updates

###### New packages

###### [pas.plugins.oidc](https://github.com/eea/pas.plugins.oidc): 1.1

###### Internal

- Update constraints.txt - [Alexandru Ghica - [`07467b2`](https://github.com/eea/plone-backend/commit/07467b27b13c3a0250d3d13bb0b90dd1918418b6)]
- Update sources.ini - [Alexandru Ghica - [`58c9021`](https://github.com/eea/plone-backend/commit/58c9021189835d4fa5e732a0a294c92fbbd0f337)]
- Update constraints.txt - [Alexandru Ghica - [`c58a544`](https://github.com/eea/plone-backend/commit/c58a5442fdc6f185966628e43fc28406fa290688)]

### Dependency updates

#### New packages

##### [eea.website.policy](https://github.com/eea/eea.website.policy): 1.0

### Internal

- Add missing pas.plugin.oidc and eea.website.policy to develop sources.ini - [Alin Voinea -  [`05de72d`](https://github.com/eea/eea-website-backend/commit/05de72d52f391c9cc8b36f4bf80894787837c875)]
- Release eea.website.policy 1.0 - [Alin Voinea -  [`669f0bd`](https://github.com/eea/eea-website-backend/commit/669f0bdd3e4a69b613c6d654b8310116ae6218d0)]

## [6.0.0-4](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-4) - 2022-03-15T00:25:07Z

### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 4.6 ~ 4.7

* Feature: Add custom content-rule to retract and rename old version of indicators
  [avoinea refs #147129]


## [6.0.0-3](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-3) - 2022-03-12T00:25:49Z

### Dependency updates

##### [eea.progress.workflow](https://github.com/eea/eea.progress.workflow/releases): 2.3 ~ 3.0

* Feature: Generic Profile Export / Import Workflow progress
  [avoinea refs #145772]


## [6.0.0-2](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-2) - 2022-03-08T14:09:03Z

### Plone

#### Upgrade [eeacms/plone-backend](https://github.com/eea/plone-backend): 6.0.0-1 ~ 6.0.0-2 

##### eeacms/plone-backend:[6.0.0-2](https://github.com/eea/plone-backend/releases/tag/6.0.0-2)
###### Dependency updates

###### New packages

###### [collective.exportimport](https://pypi.org/project/collective.exportimport/#changelog): 1.4

###### [hurry.filesize](https://pypi.org/project/hurry.filesize/#changelog): 0.9

###### [ijson](https://pypi.org/project/ijson/#changelog): 3.1.4

###### Internal

- Add collective.exportimport - refs #145772 - [Alin Voinea - [`e86a645`](https://github.com/eea/plone-backend/commit/e86a645853a7b1940746151e3e91831b9bc7636a)]
- Fix versions constraints - [Alin Voinea - [`74a4b9b`](https://github.com/eea/plone-backend/commit/74a4b9b6ffa4e62948e1468678d5c2ac5c89dc3e)]
- Test CORS via env - [Alin Voinea - [`3c01402`](https://github.com/eea/plone-backend/commit/3c01402fca1bab33c4bd7c9efd0c5bc6e4e652bd)]

### Internal

- Test CORS via env - [Alin Voinea -  [`8496c72`](https://github.com/eea/eea-website-backend/commit/8496c7229c053cf6190bf9c289223f1e86c887f5)]

## [6.0.0-1](https://github.com/eea/eea-website-backend/releases/tag/6.0.0-1) - 2022-03-02T13:56:05Z

### Plone

##### eeacms/plone-backend:[6.0.0-1](https://github.com/eea/plone-backend/releases/tag/6.0.0-1)
###### Plone

###### Plone [6.0.0a3](https://plone.org/download/releases/6.0.0a3)
###### Dependency updates

###### New packages

###### [argparse](https://pypi.org/project/argparse/#changelog): 1.4.0

###### [bda.cache](https://pypi.org/project/bda.cache/#changelog): 1.3.0

###### [collective.taxonomy](https://pypi.org/project/collective.taxonomy/#changelog): 2.2.0

###### [dnspython](https://pypi.org/project/dnspython/#changelog): 2.2.0

###### [eea.api.layout](https://pypi.org/project/eea.api.layout/#changelog): 3.2

###### [eea.api.taxonomy](https://pypi.org/project/eea.api.taxonomy/#changelog): 1.5

###### [eea.banner](https://pypi.org/project/eea.banner/#changelog): 1.3

###### [eea.cache](https://pypi.org/project/eea.cache/#changelog): 9.5

###### [eea.geolocation](https://pypi.org/project/eea.geolocation/#changelog): 2.1

###### [eea.kitkat](https://pypi.org/project/eea.kitkat/#changelog): 1.7

###### [eea.schema.slate](https://pypi.org/project/eea.schema.slate/#changelog): 1.2

###### [eea.sentry](https://pypi.org/project/eea.sentry/#changelog): 2.4

###### [eea.volto.policy](https://pypi.org/project/eea.volto.policy/#changelog): 1.7

###### [eea.zotero](https://pypi.org/project/eea.zotero/#changelog): 1.4

###### [eventlet](https://pypi.org/project/eventlet/#changelog): 0.33.0

###### [five.globalrequest](https://pypi.org/project/five.globalrequest/#changelog): 99.1

###### [greenlet](https://pypi.org/project/greenlet/#changelog): 1.1.2

###### [libvcs](https://pypi.org/project/libvcs/#changelog): 0.11.0

###### [mxdev](https://pypi.org/project/mxdev/#changelog): 2.0.0

###### [node](https://pypi.org/project/node/#changelog): 0.9.28

###### [node.ext.ldap](https://pypi.org/project/node.ext.ldap/#changelog): 1.0rc2

###### [node.ext.ugm](https://pypi.org/project/node.ext.ugm/#changelog): 0.9.13

###### [odict](https://pypi.org/project/odict/#changelog): 1.8.0

###### [pas.plugins.ldap](https://pypi.org/project/pas.plugins.ldap/#changelog): 1.8.1

###### [passlib](https://pypi.org/project/passlib/#changelog): 1.7.4

###### [plumber](https://pypi.org/project/plumber/#changelog): 1.6

###### [python-memcached](https://pypi.org/project/python-memcached/#changelog): 1.59

###### [PyYAML](https://pypi.org/project/PyYAML/#changelog): 6.0

###### [sentry-sdk](https://pypi.org/project/sentry-sdk/#changelog): 1.5.6

###### [yafowil](https://pypi.org/project/yafowil/#changelog): 2.3.4

###### [yafowil.plone](https://pypi.org/project/yafowil.plone/#changelog): 4.0.0a3

###### [yafowil.widget.array](https://pypi.org/project/yafowil.widget.array/#changelog): 1.6.1

###### [yafowil.widget.dict](https://pypi.org/project/yafowil.widget.dict/#changelog): 1.8

###### [yafowil.yaml](https://pypi.org/project/yafowil.yaml/#changelog): 1.3.1

###### Internal

- Update FROM base image to 6.0.0a1-python39 - [Alin Voinea - [`2cd0e98`](https://github.com/eea/plone-backend/commit/2cd0e98669b9b84e107aa7b9fceac53573e47233)]
- Update tests - [Alin Voinea - [`d291e6b`](https://github.com/eea/plone-backend/commit/d291e6ba9b498ed3e5495939cc591cfb050e81e8)]
- Squashed commit of the following:

commit aaba722c6b9f3aec0b4ba561583c0e4bfab96703
Author: Alin Voinea <contact@avoinea.com>
Date: Tue Nov 23 17:48:28 2021 +0200

 Release eea.volto.policy 1.7

commit bb673fa853a63f8180304936b5a9b8dd02ec528b
Author: Alin Voinea <contact@avoinea.com>
Date: Tue Nov 23 12:49:04 2021 +0200

 Release eea.kitkat 1.4

commit 1f3512ef4a4649d448e61dd93901aaeb4961b709
Author: Alin Voinea <contact@avoinea.com>
Date: Tue Nov 23 10:13:49 2021 +0200

 Release collective.taxonomy 2.1.1

commit 361faaf99c0cea7b263cd92bfb39ba77b5f27fc7
Author: Alin Voinea <contact@avoinea.com>
Date: Mon Nov 22 23:44:12 2021 +0200

 Add eea.kitkat - [Alin Voinea - [`d9f8796`](https://github.com/eea/plone-backend/commit/d9f879636cb4df0add8d88ae3f20e492171040ba)]
- Upgrade to Plone 6 alpha2; Add mxdev - [Alin Voinea - [`6669c3f`](https://github.com/eea/plone-backend/commit/6669c3fc15fd618c7211ee9c6dcd55edd7365128)]
- Add eea.cache pin - [Alin Voinea - [`870e9cb`](https://github.com/eea/plone-backend/commit/870e9cb2efbca3b4a24e54509677ba095d8c68a3)]
- Release eea.kitkat 1.5 - [Alin Voinea - [`822862a`](https://github.com/eea/plone-backend/commit/822862a5f8ed874c3b89f2bee0217f69a0289d91)]
- Add default PROFILES env - [Alin Voinea - [`bd2691f`](https://github.com/eea/plone-backend/commit/bd2691f5bb21c6b37496cc24e155a4b4dcdd2421)]
- Add references to Plone 5 version of this image - [Alin Voinea - [`b51a783`](https://github.com/eea/plone-backend/commit/b51a783da82e9cf9a69d3ab5bce3cb2ff5f802fd)]
- Disable fault test - [Alin Voinea - [`68c2be5`](https://github.com/eea/plone-backend/commit/68c2be5fbb4d1492e730ee51d044048623096546)]
- Update README with build badges - [Alin Voinea - [`73d83b0`](https://github.com/eea/plone-backend/commit/73d83b0786204f5182285011fba5535d9cf1e6a8)]
- Upgrade to Plone 6.0.0a3 - [Alin Voinea - [`1f64c44`](https://github.com/eea/plone-backend/commit/1f64c44f84df5317a92a8d7cf4333da65e0dae18)]
- Release eea.banner 1.0 - refs #142078 - [Alin Voinea - [`130f473`](https://github.com/eea/plone-backend/commit/130f473053c226ede52c4d4e52e8125d74406fd3)]
- Release eea.banner 1.1 - [Alin Voinea - [`dc4f633`](https://github.com/eea/plone-backend/commit/dc4f63387051a9e65c3421671307d4ffd95bb5b0)]
- Release eea.kitkat 1.6; eea.banner 1.2 - [Alin Voinea - [`12b26dd`](https://github.com/eea/plone-backend/commit/12b26dd4ec559d31689c1056bd4c0156002a9929)]
- Update constraints - eea.kitkat 1.7 - [Alin Voinea - [`6a39437`](https://github.com/eea/plone-backend/commit/6a39437cb404b6a62b813a0ad304d0e643464bb2)]
- Add develop environment - [Alin Voinea - [`e135e84`](https://github.com/eea/plone-backend/commit/e135e847662719ac36b2882e8ea6fee6ac3f5dc4)]
- Cleanup - [Alin Voinea - [`ca6d0e8`](https://github.com/eea/plone-backend/commit/ca6d0e8c4b543f7efb99318aafd0e5f215bcfbbf)]
- Fix push url for mxdev (not supported, yet) - [Alin Voinea - [`fb03a47`](https://github.com/eea/plone-backend/commit/fb03a47d63c0274a26348ca8bf9ac58050773bbf)]
- Add LDAP support - [Alin Voinea - [`c903b7b`](https://github.com/eea/plone-backend/commit/c903b7bba265b38d01b67b0b2b05d7f0c4c0c351)]
- Fix pas.plugins.ldap version pin - [Alin Voinea - [`786b873`](https://github.com/eea/plone-backend/commit/786b873252ea8d8ef6f1e3638b700711c3f0f14b)]
- Fix system dependencies for LDAP integration; Pin all python lib versions - [Alin Voinea - [`b9e6b42`](https://github.com/eea/plone-backend/commit/b9e6b422c5a67bdf120acc5b35c7dc61d01b761b)]
- Add script to calculate release - [valentinab25 - [`0d08550`](https://github.com/eea/plone-backend/commit/0d0855088771aaa79637c166f4d68a619d4b18bb)]
### Dependency updates

##### [eea.dexterity.indicators](https://github.com/eea/eea.dexterity.indicators/releases): 4.4 ~ 4.6

* Feature: Add docker-compose.yml to easily develop this add-on with Docker
  [avoinea]
* Change: Allow IMS Folder globally by default
  [avoinea]

* Upgrade step: Within "Plone > Site setup > Add-ons" click on
  upgrade button available for eea.dexterity.indicators.
  [avoinea refs #143896]
* Feature: Add Short name behavior in order to allow renaming of Indicators
  [avoinea refs #143896]
* Feature: Custom @copy / @move RestAPI endpoint for IMS Folder and Indicator ctype
  to handle relative paths
  [avoinea refs #143896]
* Bug fix: Remove duplicate consultation_emails
  [avoinea]

### Internal

- Add Makefile to be used within development environments - [Alin Voinea -  [`9010ca0`](https://github.com/eea/eea-website-backend/commit/9010ca0a4c94a8d9c450a526dee351a4da297d93)]
- Fix used python - [Alin Voinea -  [`02e3ecb`](https://github.com/eea/eea-website-backend/commit/02e3ecb41f8201bd4997b65d6c2ee249837c4a08)]
- Use latest pip - [Alin Voinea -  [`eccd851`](https://github.com/eea/eea-website-backend/commit/eccd85176a83d20d4b4077e7b207b17a8ea1ffb5)]
- Pin Plone version to 6.0.0a3 - [Alin Voinea -  [`9f3399b`](https://github.com/eea/eea-website-backend/commit/9f3399b4860368f1c59d22a6358f12ecbad43df1)]
- Add development documentation - [Alin Voinea -  [`9a61192`](https://github.com/eea/eea-website-backend/commit/9a61192b5da9f227d59865d16a12372aedd85157)]
- Make Python configurable - [Alin Voinea -  [`f3dfdd8`](https://github.com/eea/eea-website-backend/commit/f3dfdd89bde05b58963bd1fd4fce981484cb27bf)]
- Cosmetics - [Alin Voinea -  [`7edd37a`](https://github.com/eea/eea-website-backend/commit/7edd37a1b9f3f68a258e6313dcec2e8d8940e3ec)]
- Reorganize Makefile - [Alin Voinea -  [`b9ba7c4`](https://github.com/eea/eea-website-backend/commit/b9ba7c4f66d5c19346dae8d75ba1f54bf9c00bda)]
- Move development environment to dedicated develop folder - [Alin Voinea -  [`5f52168`](https://github.com/eea/eea-website-backend/commit/5f521689c8b61a4af51883f847f897fd8ca9ba7f)]
- Fix develop docs path - [Alin Voinea -  [`541732f`](https://github.com/eea/eea-website-backend/commit/541732f9d0b039e42e43a6b71605e34a929a87e8)]
- Fix local development blobstorage - [Alin Voinea -  [`d549037`](https://github.com/eea/eea-website-backend/commit/d549037e0b82c2b3c6f788db9aa8bd5330467f6e)]
- Python version can be also 3.7 for dev - [Alin Voinea -  [`0de7d2b`](https://github.com/eea/eea-website-backend/commit/0de7d2b5bb266d2aa7f8f94c06c895d55544de58)]
- Cosmetics - [Alin Voinea -  [`3b7a604`](https://github.com/eea/eea-website-backend/commit/3b7a604433f56b449efd63b3f1d7559d77f193fa)]
- Add default .vscode conf - [Alin Voinea -  [`42265bb`](https://github.com/eea/eea-website-backend/commit/42265bb9d21113f8dad2b5d57e6f6f7f5575dc33)]
- Add eea.banner to source.ini - [Alin Voinea -  [`fe89b97`](https://github.com/eea/eea-website-backend/commit/fe89b9775df4cca4383c7393c7dc8f7b35afd949)]
- Testing add-ons: Install zope.testrunner and update docs - [Alin Voinea -  [`a5d9931`](https://github.com/eea/eea-website-backend/commit/a5d9931982a85f97ebae8355c8566738316ccc14)]
- Update docs about develop and cleanup - [Alin Voinea -  [`79973ac`](https://github.com/eea/eea-website-backend/commit/79973ac9cc8c9009eb0969295b8f28ff4c13c2cf)]
- Cosmetics - [Alin Voinea -  [`b1fb187`](https://github.com/eea/eea-website-backend/commit/b1fb1870f30ea22910efa93c6018c55cd3317356)]
- Cosmetics - [Alin Voinea -  [`6b80286`](https://github.com/eea/eea-website-backend/commit/6b8028621b840ffdcf2b0b581a02eef464b5d7b1)]
- Devel docker image for eea-website-backend - [Alin Voinea -  [`03a2a44`](https://github.com/eea/eea-website-backend/commit/03a2a44a5173a097ffd45c7651ffaec9b1354ab1)]
- Fix PIP_PARAMS - [Alin Voinea -  [`7299cbf`](https://github.com/eea/eea-website-backend/commit/7299cbf8cba2e4c49fdbf5903c4f5fd895348f5f)]
- Add dev tools to devel image - [Alin Voinea -  [`6dc7bbd`](https://github.com/eea/eea-website-backend/commit/6dc7bbdc1a500804f51d0e3cd6b5919d54157dfb)]
- vscode: Set default python formatter to black - [Alin Voinea -  [`1e4ba62`](https://github.com/eea/eea-website-backend/commit/1e4ba629880c2f4a3698c389713b55ab2e773372)]
- Move release section to different file; upgrade eea.dexterity.indicators to 4.6 - [Alin Voinea -  [`c31f465`](https://github.com/eea/eea-website-backend/commit/c31f465ca90726f9b8f87f486ac532f749e6973f)]
- Push url not supported yet by mxdev

See https://github.com/bluedynamics/mxdev/issues/4 - [Alin Voinea -  [`1b5cf50`](https://github.com/eea/eea-website-backend/commit/1b5cf505ac112366c1e1dd832d132e54a16637c1)]
- Add script to calculate next release - [valentinab25 -  [`9ad9fba`](https://github.com/eea/eea-website-backend/commit/9ad9fba6d9e53e0245039cf7ea09851a5bf968b2)]

