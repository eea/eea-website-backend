FROM eeacms/plone-backend:6.1.7-1
ENV PROFILES="eea.website.policy:default"

COPY requirements.txt constraints.txt /app/
RUN ./bin/pip install -r requirements.txt -c constraints.txt \
    && ./bin/python -c "import pathlib; from zope.i18n.compile import compile_mo_file; [compile_mo_file(p.stem, str(p.parent)) for p in pathlib.Path('/app/lib').rglob('*.po') if p.parent.name == 'LC_MESSAGES']" \
    && find /app -not -user plone -exec chown plone:plone {} \+

USER 500:500
