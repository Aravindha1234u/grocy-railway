FROM linuxserver/grocy:latest

# ------------------------------------------------------------------------------
# FIX: Railway IPv6 Resolver Issue
# ------------------------------------------------------------------------------
# We create the directory first using 'mkdir -p' to avoid the "nonexistent directory" error.
# Then we inject the script that overwrites the Nginx resolver config.
# ------------------------------------------------------------------------------

RUN mkdir -p /custom-cont-init.d && \
    echo -e "#!/bin/bash\necho 'resolver 8.8.8.8 valid=30s;' > /config/nginx/resolver.conf" > /custom-cont-init.d/99-fix-resolver && \
    chmod +x /custom-cont-init.d/99-fix-resolver