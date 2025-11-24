FROM linuxserver/grocy:latest

# ------------------------------------------------------------------------------
# FIX: Railway IPv6 Resolver Issue
# ------------------------------------------------------------------------------
# LSIO images try to auto-detect the DNS from /etc/resolv.conf. 
# Railway provides an IPv6 address (fd12::...), which the LSIO script 
# fails to wrap in brackets [] for Nginx, causing a syntax error.
#
# We create a custom init script that runs just before services start 
# to force the resolver to a safe IPv4 address (Google DNS).
# ------------------------------------------------------------------------------

RUN echo -e "#!/bin/bash\necho 'resolver 8.8.8.8 valid=30s;' > /config/nginx/resolver.conf" > /custom-cont-init.d/99-fix-resolver && \
    chmod +x /custom-cont-init.d/99-fix-resolver