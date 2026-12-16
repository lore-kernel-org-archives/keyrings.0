Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423440;
	b=EpPMKolszmv8zSh8S770zSx8oJGCqVnlgWqcc2RGlSc+KF5XnpvBkhkpu6cvgxJKGG0p
	 lnvwfHzw/nl0lUsqND9vOh2sxo4btb7QfkcjHqUruVX/YlGZcVLQbuKx1BEKi6o1rssY7
	 S4Dd6WZS7OPFse7whKS82Ic0Pxl2ATjFby2/ehfcsdXtOpzIzGMsOghUeSJbXZ+pG4eOb
	 EsPK0h02GYZGc0Tjx1EsU34LuhWHaf/LmhzfXuywMLgg+Xqm3z91GeazQJ8s//lyf83Eu
	 l7/947Scawe3poMoPz3uhU4gbD2tgJAgB/PG9hHoL777hOFWkcqfxPm3D1tktt/vxnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423440;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e/LfcgS9D/dMJFNO9OgOKx/9XvN3oAKf5jRyrs9abdQ=;
	b=GFqB+LQZ2zFDMUAVDSZbk2tUofNuNto+AWUFnXvHywFVdvFoFLA/wMIcHdpOITlj1+86
	 g25Rzb+4wxFkSEBLVthopkQa9sfBoy9sbkEfCfpw6gCfexDO7ejfHUXJGbvdLQwxPRPuQ
	 sPHH2wvSRKBjfV95FVN67JU5/n8Bi3OZRiKgNHUh8lYvgmu66iq7R1IpBUz6bvOtK+vOl
	 7zEfTkqJ8kjg7AL6ssfXgqxGM6D+lzaK/xps5JFjalPoAQ7o9GxH2PqIQh6oFGN8/JVzo
	 coTX2o8J9jYFRkcZiJpvBBL0EgN4aGz7fCUxRg0ROAmfB0m6WJifnDSNrbG005CJw2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwbPKaPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D11606A31D
	for <keyrings@vger.kernel.org>; Wed, 16 Dec 2026 12:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AwbPKaPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A36CC1F00936;
	Wed, 16 Dec 2026 12:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423440;
	bh=e/LfcgS9D/dMJFNO9OgOKx/9XvN3oAKf5jRyrs9abdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AwbPKaPhrqeFLofCUtNfvszqcEkj+yrs52ulmAq7KS4RiXa2JKo8RNh+dFMGsbZPp
	 pbSvYCenrtKJMI31aIfTNdurwWJE/U5JHIN4prNdJJoOBFNf+KtwG1v6uaIJ4FiFvB
	 oru2lHSLXDsY53bnfulpnLgyry4y+SScVIjQlEZdDzmDLvdCu1kEofA5c8hmBmhKAq
	 U+HUNxjLUu63PLYrOsiRoZiKHc+rb5TNBnFjmFBIlmGpvBsulEByWojO/eiiNGkxds
	 4rHr/1KRL7ATNZPAfgLTAJLOHLe7hhlrKhBIYoRUn6ub1s60E/3itOUoVeUoS5smrq
	 pPtQoQbwdpYXg==
Message-ID: <sashiko-outbox-272997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 06/11] nvme-common: Separate out keytype 'psk'
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hannes Reinecke" <hare@kernel.org>, "Keith Busch" <kbusch@kernel.org>, "Jens
 Axboe" <axboe@kernel.dk>, "Christoph Hellwig" <hch@lst.de>, "Sagi Grimberg" <sagi@grimberg.me>, "Hannes
 Reinecke" <hare@suse.de>, "Chaitanya Kulkarni" <kch@nvidia.com>, "Eric
 Biggers" <ebiggers@kernel.org>, "David Howells" <dhowells@redhat.com>, "Jarkko
 Sakkinen" <jarkko@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Kees
 Cook" <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, keyrings@vger.kernel.org
In-Reply-To: <20261216-dhchap-keyring-v4-v9-6-6fa48550137d@kernel.org>
References: <20261216-dhchap-keyring-v4-v9-0-6fa48550137d@kernel.org>
 <20261216-dhchap-keyring-v4-v9-6-6fa48550137d@kernel.org>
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
Date: Wed, 16 Dec 2026 12:17:19 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] nvme-common: Kconfig inversion breaks vmlinux link on
  nvme_tls_psk_lookup()
- [High] nvme-common: uninitialized ret in nvme_tls_psk_validate_key()
- [High] nvme-fabrics: NVMF_OPT_KEYRING rejects keyrings via
  nvme_tls_psk_validate_key()
- [Low] nvme-common: MAINTAINERS typo keytype-psk.c instead of
  keytype_psk.c
- [Low] nvme-common: unnecessary select CRC32 in config NVME_KEYTYPE_PSK
--

commit 53121c3a7f3e9d434168969da0a26660fa0eb182
Author: Hannes Reinecke <hare@kernel.org>

nvme-common: Separate out keytype 'psk'

This commit moves the 'psk' key_type definition along with its lookup and
validation helpers out of drivers/nvme/common/keyring.c into a separate
nvme-keytype-psk module to avoid circular references with the keystore
rework.

> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065d..5a329c4d10c42 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -20051,6 +20051,7 @@ NVM EXPRESS FABRICS AUTHENTICATION
>  M:	Hannes Reinecke <hare@suse.de>
>  L:	linux-nvme@lists.infradead.org
>  S:	Supported
> +F:	drivers/nvme/common/keytype-psk.c
>  F:	drivers/nvme/host/auth.c
>  F:	drivers/nvme/target/auth.c
>  F:	drivers/nvme/target/fabrics-cmd-auth.c

[Severity: Low]
This path uses a hyphen (keytype-psk.c), whereas the new source file is
named drivers/nvme/common/keytype_psk.c.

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

[Severity: Low]
Is select CRC32 needed here?  drivers/nvme/common/keytype_psk.c does not
use any CRC32 helpers.

> +       select NVME_KEYRING

[Severity: High]
Can this Kconfig dependency cause a vmlinux link failure on
nvme_tls_psk_lookup()?

drivers/nvme/common/keyring.c calls nvme_tls_psk_lookup() inside
nvme_tls_psk_default() under #if IS_ENABLED(CONFIG_NVME_KEYTYPE_PSK), while
keytype_psk.c does not call into keyring.c.  Because NVME_KEYTYPE_PSK
selects NVME_KEYRING instead of the reverse, a configuration with built-in
CONFIG_BLK_DEV_NVME=3Dy and CONFIG_NVME_HOST_AUTH=3Dy (forcing
CONFIG_NVME_KEYRING=3Dy) paired with modular CONFIG_NVME_TCP=3Dm and
CONFIG_NVME_TCP_TLS=3Dy (selecting CONFIG_NVME_KEYTYPE_PSK=3Dm) fails to li=
nk
vmlinux with an undefined reference to nvme_tls_psk_lookup().

Switching IS_ENABLED() to IS_REACHABLE() in keyring.c would silently
compile out nvme_tls_psk_default() and nvme_tls_psk_refresh() for modular
TLS transports, so Kconfig or the function placement needs to prevent
CONFIG_NVME_KEYRING=3Dy with CONFIG_NVME_KEYTYPE_PSK=3Dm.

[ ... ]

> diff --git a/drivers/nvme/common/keytype_psk.c b/drivers/nvme/common/keyt=
ype_psk.c
> new file mode 100644
> index 0000000000000..b6edad0667413
> --- /dev/null
> +++ b/drivers/nvme/common/keytype_psk.c

[ ... ]

> +int nvme_tls_psk_validate_key(struct key *key)
> +{
> +	int ret;
> +
> +	if (IS_ERR_OR_NULL(key))
> +		return -ENOKEY;
> +	down_read(&key->sem);
> +	if (key_is_negative(key))
> +		ret =3D -EKEYEXPIRED;
> +	if (!ret)
> +		ret =3D key_validate(key);

[Severity: High]
Is ret uninitialized when key_is_negative(key) is false?

For any normal positive key, if (!ret) reads stack garbage and skips
key_validate() and the key->type check whenever it is non-zero.  This
breaks valid TLS handshakes on both host and target, and in
nvmf_parse_key() -> nvmf_parse_options() a negative stack value below
-MAX_ERRNO wrapped in ERR_PTR(ret) bypasses IS_ERR() and stores a wild
pointer in opts->tls_key.

The commit message also does not mention the new key_is_negative(key)
check, and checking key_is_negative() instead of !key_is_positive() still
allows uninstantiated keys through once ret is initialized to 0.

> +	if (!ret && key->type !=3D &nvme_tls_psk_key_type)
> +		ret =3D -EKEYREJECTED;
> +	up_read(&key->sem);
> +	return ret;
> +}

[Severity: High]
Does this key->type check break the keyring=3D (NVMF_OPT_KEYRING) option?

In drivers/nvme/host/fabrics.c, nvmf_parse_options() still calls
nvmf_parse_key() for NVMF_OPT_KEYRING, which commit "nvme-keyring: drop
nvme_tls_psk_revoked()" changed to call nvme_tls_psk_validate_key():

drivers/nvme/host/fabrics.c:nvmf_parse_options() {
	...
	case NVMF_OPT_KEYRING:
		if (match_int(args, &key_id) || key_id <=3D 0) {
			ret =3D -EINVAL;
			goto out;
		}
		key =3D nvmf_parse_key(key_id);
	...
}

Because a keyring has key->type =3D=3D &key_type_keyring rather than
&nvme_tls_psk_key_type, every valid keyring serial ID passed via keyring=3D
is rejected with -EKEYREJECTED once ret is initialized.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-dhchap-key=
ring-v4-v9-0-6fa48550137d@kernel.org?part=3D6
