Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439667;
	b=kg1mXVRnYSRRvH3Kyf2EUFubpskhjXbeauA6GQo23ohO7zN/TDvnl6DriyW1GL4iNFHP
	 OI7zE35WBzHFvK5HYg3+DpzavkldPWc3fhzLvH98YmBSfA1z/xcJUOtYcjRKf6Tsy+9Jh
	 bNnby7oZVNvOjyAtSDy4gm/cC33Mrh2xCOlAeXPuNsoETa035aTZtD1wYdZSP58WYJMdL
	 zK4A3dsba71LRsLzmNs2pxB8wuymn/Sa64SMgpG/jd/pVQ9pXrSDyUlOmNdr0dUorxRKa
	 EqasW+LQU2XKaLgMZ5VK3/Rp55/PiwU8Yxknnwr4GDAz3ralZZOT0Pow6GY9k486t6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439667;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BupmWSXGwx3mPS3IiXRwXGuQl2MhYT8oRnZYXwlGIYM=;
	b=z2cNEorVeSK+NHA1/NHj/7Xx0v9k8mkpnjiHUNnE8irPsjJqRK46+nCetAEsmHd0dkW4
	 FmD2+Pi9h9+xgRohQXqorKm0bLCsYrZMDXa4IiA7xX6T/Lm+sO9qDJ59+q7/EjUHD7Nqs
	 QeVEnQtkMUwtOFyzwMfuyJ22gF+3gY3YJXFSW+LOSXoaay/m6wnyH/qoUPAFjaShBz7nl
	 f4IS2/haDKlLjFKyGtNRpHowFDRSRzku7V9JRuiwnEJNwM8C98vli1G2cfDD0N/e/XvXE
	 ZacbWxjyMxCSQh/7olK8v5r7X7DyvqzCqc63soHt4QOIUh4krxW/SqRWrWjUVxh7G0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhWnJ3UW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FCB4606A31D
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 16:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IhWnJ3UW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6CE11F00936;
	Wed, 16 Dec 2026 16:47:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439666;
	bh=BupmWSXGwx3mPS3IiXRwXGuQl2MhYT8oRnZYXwlGIYM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IhWnJ3UWrMzq57D76vSE9ib6YnQEmUFW+VuQ01PKBbg+3b7w/DvfXbgFVybrYDIPl
	 ZaD1n3PZbDQXTXwam1wKShsOAsG3wucurHsh/qavn+YtG9iQ5p+vsuxZeOu9KXzmTp
	 fWkInOMUqXCDDMAaKfcDC6wBXlim7QO4DV1zx0Bsyu/XPWlPu+y9rriPXH/3iN8v3s
	 a2YypRzCXygP5dV17rbGNBjIPXZWxCAliSdvuyXaUOMWcISnt6fC8teyScn5SRKXOt
	 Kql8vSHqTjhD7O+z2Z+twQstKdZdFymY4e+vn+3MuRVukJ7ug3BTMq0LDInZkWiLjH
	 yK0rGC3WycnTQ==
Message-ID: <sashiko-outbox-273520@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 06/11] nvme-common: Separate out keytype 'psk'
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v10-6-2aa8028e00fa@kernel.org>
References: <20261216-dhchap-keyring-v4-v10-0-2aa8028e00fa@kernel.org>
 <20261216-dhchap-keyring-v4-v10-6-2aa8028e00fa@kernel.org>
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
Date: Wed, 16 Dec 2026 16:47:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] nvme-common: NVME_KEYRING=3Dy with NVME_KEYTYPE_PSK=3Dm breaks
  vmlinux link
- [High] nvmet: dropping NVME_KEYRING select breaks vmlinux link and
  target TLS
- [Medium] nvme-common: missing inline on nvme_keyring_validate() stub
  breaks WERROR
--

commit 8415b10331445be06305f022c28542a9fb6adbfd
Author: Hannes Reinecke <hare@kernel.org>

nvme-common: Separate out keytype 'psk'

This commit moves the 'psk' keytype definition and its lookup and validation
helpers out of drivers/nvme/common/keyring.c into a separate nvme-keytype-p=
sk
module selected via CONFIG_NVME_KEYTYPE_PSK.

> diff --git a/drivers/nvme/common/Kconfig b/drivers/nvme/common/Kconfig
> index f1639db65fd38..f62b0080d8ab5 100644
> --- a/drivers/nvme/common/Kconfig
> +++ b/drivers/nvme/common/Kconfig
> @@ -3,6 +3,11 @@
>  config NVME_KEYRING
>         tristate
>         select KEYS
> +       select NVME_KEYTYPE_PSK if NVME_TCP_TLS
> +
> +config NVME_KEYTYPE_PSK
> +       tristate
> +       select KEYS

[Severity: High]
Can this break vmlinux linkage when CONFIG_NVME_KEYRING=3Dy and
CONFIG_NVME_KEYTYPE_PSK=3Dm?

With CONFIG_NVME_HOST_AUTH=3Dy, CONFIG_NVME_TCP_TLS=3Dn, CONFIG_NVME_TARGET=
=3Dm,
and CONFIG_NVME_TARGET_TCP_TLS=3Dy, NVME_HOST_AUTH forces CONFIG_NVME_KEYRI=
NG=3Dy
while NVME_TARGET selects CONFIG_NVME_KEYTYPE_PSK=3Dm.  Because
IS_ENABLED(CONFIG_NVME_KEYTYPE_PSK) is true for m, built-in
nvme_tls_psk_default() calls nvme_tls_psk_lookup() in modular
nvme-keytype-psk.ko, failing the vmlinux link with an undefined reference.

Selecting NVME_KEYTYPE_PSK if NVME_TCP_TLS || NVME_TARGET_TCP_TLS under
config NVME_KEYRING avoids the mismatch.

[ ... ]

> diff --git a/drivers/nvme/target/Kconfig b/drivers/nvme/target/Kconfig
> index 69bde270115e2..c0cb0dbc4ff47 100644
> --- a/drivers/nvme/target/Kconfig
> +++ b/drivers/nvme/target/Kconfig
> @@ -4,8 +4,7 @@ config NVME_TARGET
>  	tristate "NVMe Target support"
>  	depends on BLOCK
>  	select CONFIGFS_FS
> -	select NVME_KEYRING if NVME_TARGET_TCP_TLS
> -	select KEYS if NVME_TARGET_TCP_TLS
> +	select NVME_KEYTYPE_PSK if NVME_TARGET_TCP_TLS
>  	select SGL_ALLOC

[Severity: High]
Does dropping "select NVME_KEYRING if NVME_TARGET_TCP_TLS" break both vmlin=
ux
linkage and standalone target TLS?

When CONFIG_NVME_TARGET=3Dy and CONFIG_NVME_KEYRING=3Dm (for example with
CONFIG_NVME_TCP=3Dm and CONFIG_NVME_TCP_TLS=3Dy), built-in nvmet_ports_make=
() and
nvmet_auth_insert_psk() call nvme_keyring_id() and nvme_tls_psk_refresh() in
modular nvme-keyring.ko, failing the vmlinux link.

In a target-only TLS build (CONFIG_NVME_TARGET_TCP_TLS=3Dy with
CONFIG_NVME_KEYRING=3Dn), nvme_keyring_id() resolves to the stub returning =
0,
leaving port->keyring NULL so nvmet_addr_tsas_store() rejects enabling TLS
1.3 with -EINVAL; nvmet_auth_insert_psk() also fails with -ENOTSUPP.

Keeping "select NVME_KEYRING if NVME_TARGET_TCP_TLS" alongside
NVME_KEYTYPE_PSK fixes both problems.

> diff --git a/include/linux/nvme-keyring.h b/include/linux/nvme-keyring.h
> index 5db12c4de1b07..79fc37c2d43e2 100644
> --- a/include/linux/nvme-keyring.h
> +++ b/include/linux/nvme-keyring.h

[ ... ]

> @@ -35,10 +51,6 @@ static inline key_serial_t nvme_keyring_id(void)
>  {
>  	return 0;
>  }
> -static inline int nvme_tls_psk_validate_key(struct key *key)
> -{
> -	return -EKEYREJECTED;
> -}
>  static int nvme_keyring_validate(struct key *keyring)
>  {
>  	return -EKEYREJECTED;

[Severity: Medium]
Should nvme_keyring_validate() be marked inline like the other stubs in this
#else block?

Without inline, compiling a translation unit that includes
include/linux/nvme-keyring.h without calling nvme_keyring_validate() (such =
as
the new drivers/nvme/common/keytype-psk.c) with CONFIG_NVME_KEYRING=3Dn tri=
ggers
-Wunused-function and fails the build under CONFIG_WERROR=3Dy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v10-0-2aa8028e00fa@kernel.org?part=3D6
