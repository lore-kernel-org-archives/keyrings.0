Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733737;
	b=OmX/ZCBeGF8ahP//hbCqZ8SnbNk7SsbNoAHLd1cOAfW9zKib07cm+zaM7pqwon0u/q2K
	 UK64Ve33oLHlNWTzDd0Tw642TpR/WRW1BVIQIKJtVTzqcncoLlYUWLTuUcfbRYJF1urty
	 2p9Bv2ayi/xaTprSHUZ0dAKdsbQF5N+rEURYnx+Qn6bZiEPf4c+0jDMo4Ck4SqlYQHJGg
	 o0fAeEYZrYKCU9RvXH/hHEn+dlO3m790DNWMX91IMUBIpoD8HGfcUHlhs5pCzNWm5/ZPf
	 TwTjAxSjBaJhvKdCrcHUBTperXJCEehFUs+7/bVVJaO3wAsiL4Kl0xGpIXRsiUujKDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733737;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ExQCMsK8RjO7vrZvLynkZQ2nuX5jUs2um/sc/zqIjJ4=;
	b=enXrZHLG+I4XgBFciF8U7Ub2Ko4WWueAwIZELFa4/LH+Q8SEuiHHxt+PdnmO/YpSnkrL
	 wmd8OqHHXw4Z9PawmuESE/4x7JyhliqpnNmgKAKIDOfLRb4vAtvK8X893KNGlENLUpGEM
	 v5v9S9tz76m7osCexTIHyfduCUjfD+9YgtqReVDayeDj64UIEQGBVGetzzV3AMAB1gIqu
	 ssIB2Jh5zfnuQhgLPVaqmTN2deydFjqYvbAUXO2yOeIT1a3np3fzX4sKdbMmU3yG9e/qd
	 cdC15rHUR/O07zcQWF945F5OqA4bUyHCCOMcTVgzSM98BKwxSDccyBE5wRZgYxQyY+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBpApFS7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF353606A335
	for <keyrings@vger.kernel.org>; Tue,  8 Dec 2026 12:42:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBpApFS7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A54B21F00A04;
	Tue,  8 Dec 2026 12:42:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733737;
	bh=ExQCMsK8RjO7vrZvLynkZQ2nuX5jUs2um/sc/zqIjJ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kBpApFS7ql1QlPu0y9eiS3A6DC1ETst7CKI59F/UEkH448//f0fH5x2Epifd7PkrO
	 hZNmXZ6bhCc+ITtYbtvO61xd9XP5JUWsXOcZmkRGdvN285Hu/cK4brq6fPO6HqYUjP
	 a4Xq16yQ7X0c47jzqMap/YBTt32M6J/1QmjX+v1AbwopklSKOszRB8snorwarq8xBh
	 R7ULzA5QBGrhwLpAKqQw2Q2dI4cJmRhqlOeMy/nQ/M3bXlRT9H3aAQfWD9MrRd9NxM
	 NpfDEtWhb6NZTa1/8WqL75iShYUN8ayYG8+oaiZj0Nsd0SaN/5SWyjAN47mHO3wDig
	 UZ/euX4mi16/g==
Message-ID: <sashiko-outbox-256488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 05/15] nvme-common: Separate out keytype 'psk'
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261208-dhchap-keyring-v4-v8-5-78b559207d47@kernel.org>
References: <20261208-dhchap-keyring-v4-v8-0-78b559207d47@kernel.org>
 <20261208-dhchap-keyring-v4-v8-5-78b559207d47@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: keyrings@vger.kernel.org
List-Id: <keyrings.vger.kernel.org>
List-Post: <mailto:keyrings@vger.kernel.org>
List-Help: <mailto:keyrings+help@vger.kernel.org>
List-Subscribe: <mailto:keyrings+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:keyrings+unsubscribe@vger.kernel.org>
List-Owner: <mailto:keyrings+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 12:42:16 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] nvme-common: Kconfig inversion breaks vmlinux link with modular
  keytype_psk
- [High] nvme: missing NVME_KEYTYPE_PSK select in NVME_FABRICS breaks
  vmlinux link
- [High] nvmet: removing NVME_KEYRING select from NVME_TARGET breaks
  vmlinux link
- [Low] nvme-common: MAINTAINERS typo keytype-psk.c and orphaned common
  files
- [Low] nvme-common: unnecessary CRC32 select and unused headers in
  keytype_psk.c
--

commit b8749bfec74772457bea0b029b516b4cf7a0ba04
Author: Hannes Reinecke <hare@kernel.org>

nvme-common: Separate out keytype 'psk'

This commit moves the 'psk' keytype definition, lookup, and validation
helpers from drivers/nvme/common/keyring.c into a separate
drivers/nvme/common/keytype_psk.c module controlled by
CONFIG_NVME_KEYTYPE_PSK.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065d..c69ba4d35d7f3 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -20041,7 +20041,6 @@ F:	Documentation/ABI/stable/sysfs-nvme
>  F:	Documentation/admin-guide/nvme-multipath.rst
>  F:	Documentation/fault-injection/nvme-fault-injection.rst
>  F:	Documentation/nvme/
> -F:	drivers/nvme/common/
>  F:	drivers/nvme/host/
>  F:	include/linux/nvme-*.h
>  F:	include/linux/nvme.h
> @@ -20051,10 +20050,14 @@ NVM EXPRESS FABRICS AUTHENTICATION
>  M:	Hannes Reinecke <hare@suse.de>
>  L:	linux-nvme@lists.infradead.org
>  S:	Supported
> +F:	drivers/nvme/common/auth.c
> +F:	drivers/nvme/common/keyring.c
> +F:	drivers/nvme/common/keytype-psk.c
>  F:	drivers/nvme/host/auth.c
>  F:	drivers/nvme/target/auth.c
>  F:	drivers/nvme/target/fabrics-cmd-auth.c
>  F:	include/linux/nvme-auth.h
> +F:	include/linux/nvme-keyring.h

[Severity: Low]
There is a typo in drivers/nvme/common/keytype-psk.c (the file created is
drivers/nvme/common/keytype_psk.c with an underscore), which breaks
scripts/get_maintainer.pl --self-test.

Removing F: drivers/nvme/common/ without matching the remaining files also
orphans Kconfig, Makefile, .kunitconfig, and tests/auth_kunit.c under
drivers/nvme/common/.

> diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
> index f1639db65fd38..6c93ecd984ba4 100644
> --- a/drivers/nvme/common/Kconfig
> +++ b/drivers/nvme/common/Kconfig
> @@ -4,6 +4,12 @@ config NVME_KEYRING
>         tristate
>         select KEYS
> =20
> +config NVME_KEYTYPE_PSK
> +       tristate
> +       select KEYS
> +       select CRC32
> +       select NVME_KEYRING
> +

[Severity: High]
Does this select direction allow CONFIG_NVME_KEYRING=3Dy with
CONFIG_NVME_KEYTYPE_PSK=3Dm, breaking the vmlinux link?

nvme_tls_psk_default() in drivers/nvme/common/keyring.c calls
nvme_tls_psk_lookup() under IS_ENABLED(CONFIG_NVME_KEYTYPE_PSK), while
keytype_psk.c calls no symbols from keyring.c.

With CONFIG_BLK_DEV_NVME=3Dy, CONFIG_NVME_HOST_AUTH=3Dy (forcing
CONFIG_NVME_KEYRING=3Dy), CONFIG_NVME_TCP=3Dm, and CONFIG_NVME_TCP_TLS=3Dy,
CONFIG_NVME_KEYTYPE_PSK evaluates to m.  Built-in keyring.o then fails
to link vmlinux with an undefined reference to nvme_tls_psk_lookup().

[ ... ]

> diff --git a/drivers/nvme/common/keytype_psk.c b/drivers/nvme/common/keyt=
ype_psk.c
> new file mode 100644
> index 0000000000000..71c48409e8027
> --- /dev/null
> +++ b/drivers/nvme/common/keytype_psk.c
> @@ -0,0 +1,124 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright (c) 2023 Hannes Reinecke, SUSE Labs
> + */
> +
> +#include <linux/module.h>
> +#include <linux/crc32.h>
> +#include <linux/base64.h>
> +#include <linux/unaligned.h>
> +#include <linux/seq_file.h>
> +#include <linux/key-type.h>
> +#include <keys/user-type.h>
> +#include <linux/nvme.h>
> +#include <linux/nvme-tcp.h>
> +#include <linux/nvme-keyring.h>

[Severity: Low]
keytype_psk.c does not use linux/crc32.h, linux/base64.h,
linux/unaligned.h, linux/seq_file.h, or linux/nvme-tcp.h.  Similarly,
config NVME_KEYTYPE_PSK in drivers/nvme/common/Kconfig selects CRC32
unnecessarily, pulling it into NVMe target-only TLS builds.

[ ... ]

> diff --git a/drivers/nvme/host/Kconfig b/drivers/nvme/host/Kconfig
> index 31974c7dd20c9..b9efd66cec99c 100644
> --- a/drivers/nvme/host/Kconfig
> +++ b/drivers/nvme/host/Kconfig
> @@ -103,6 +103,7 @@ config NVME_TCP_TLS
>  	select NET_HANDSHAKE
>  	select KEYS
>  	select TLS
> +	select NVME_KEYTYPE_PSK
>  	help
>  	  Enables TLS encryption for NVMe TCP using the netlink handshake API.

[Severity: High]
Can built-in fabrics.o fail to link against nvme_tls_psk_validate_key()
when CONFIG_NVME_FABRICS=3Dy and CONFIG_NVME_TCP=3Dm?

Because NVME_TCP_TLS is a bool depending on tristate NVME_TCP, selecting
NVME_KEYTYPE_PSK here evaluates to m when CONFIG_NVME_TCP=3Dm and
CONFIG_NVME_TCP_TLS=3Dy.

config NVME_FABRICS still selects NVME_KEYRING if NVME_TCP_TLS, not
NVME_KEYTYPE_PSK.  When CONFIG_NVME_FABRICS=3Dy (for example via
CONFIG_NVME_RDMA=3Dy), nvmf_parse_key() in built-in fabrics.o references
modular nvme_tls_psk_validate_key() and breaks the vmlinux link.

> diff --git a/drivers/nvme/target/Kconfig b/drivers/nvme/target/Kconfig
> index 69bde270115e2..0346c1b0b4254 100644
> --- a/drivers/nvme/target/Kconfig
> +++ b/drivers/nvme/target/Kconfig
> @@ -4,7 +4,6 @@ config NVME_TARGET
>  	tristate "NVMe Target support"
>  	depends on BLOCK
>  	select CONFIGFS_FS
> -	select NVME_KEYRING if NVME_TARGET_TCP_TLS
>  	select KEYS if NVME_TARGET_TCP_TLS
>  	select SGL_ALLOC
>  	help
> @@ -99,6 +98,7 @@ config NVME_TARGET_TCP_TLS
>  	depends on NVME_TARGET_TCP
>  	select NET_HANDSHAKE
>  	select TLS
> +	select NVME_KEYTYPE_PSK
>  	help
>  	  Enables TLS encryption for the NVMe TCP target using the netlink hand=
shake API.

[Severity: High]
Does removing select NVME_KEYRING from NVME_TARGET break the vmlinux link
when CONFIG_NVME_TARGET=3Dy, CONFIG_NVME_TARGET_TCP=3Dm, and
CONFIG_NVME_TARGET_TCP_TLS=3Dy?

Because NVME_TARGET_TCP_TLS depends on tristate NVME_TARGET_TCP,
selecting NVME_KEYTYPE_PSK here leaves both CONFIG_NVME_KEYTYPE_PSK and
CONFIG_NVME_KEYRING as m.

Built-in nvmet then fails to link vmlinux with undefined references to
nvme_keyring_id() in nvmet_ports_make() (and nvme_tls_psk_refresh() in
nvmet_auth_insert_psk() when CONFIG_NVME_TARGET_AUTH=3Dy).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-dhchap-key=
ring-v4-v8-0-78b559207d47@kernel.org?part=3D5
