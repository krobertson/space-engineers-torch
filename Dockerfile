FROM ghcr.io/krobertson/gameserver-wine-stable:2026.02.16

ADD --chmod=0755 spaceengineers.sh /usr/local/bin
ADD torch.cfg /opt/base/torch.cfg
ADD dedicated.cfg /opt/base/dedicated.cfg

ENV WINEDLLOVERRIDES="mscoree=n,b;mshtml=n,b"

CMD ["/usr/local/bin/spaceengineers.sh"]
